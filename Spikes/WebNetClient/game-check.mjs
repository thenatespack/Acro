// End-to-end check that games use the WebSocket transport (docs/Server.md "Web and native game
// clients"): a dedicated server (`GameRunner <module> <scene> --server --avatars`: UDP and
// WebSocket in one world), the game's Web export in Playwright's Chromium joining it with
// `?server=ws://...&bot=1`, and a native `GameRunner ... --connect <udp> --headless --bot`. Each
// must see the other's avatar walk. Then the server is stopped (SIGTERM) and the browser must
// see a clean WebSocket close (the page reports the disconnect).
//
//   node Spikes/WebNetClient/game-check.mjs <web export folder> <GameRunner binary> <module> <scene file> [log file]
//
// e.g. (after `Editor --build-game Projects/SampleGame --platform web --out <dir>`):
//   (cd ~/.acro-webtools && node <repo>/Spikes/WebNetClient/game-check.mjs <dir>/SampleGame <repo>/.build/debug/GameRunner \
//        SampleGame <repo>/Projects/SampleGame/Assets/Scenes/Main.scene)
//
// Environment: ACRO_WEBTOOLS (default ~/.acro-webtools) has playwright; WS_URL_HOST (default
// 127.0.0.1) is the host the page connects to; SECURE=1 runs the server with a throwaway
// self-signed certificate (wss://, needs the openssl command and an OpenSSL libssl).
import { createRequire } from 'node:module';
import { spawn, execFileSync } from 'node:child_process';
import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import os from 'node:os';

const tools = process.env.ACRO_WEBTOOLS ?? path.join(os.homedir(), '.acro-webtools');
const require = createRequire(path.join(tools, 'package.json'));
const { chromium } = require('playwright');
const [siteArg, runnerArg, module, sceneArg, logFile] = process.argv.slice(2);
if (!siteArg || !runnerArg || !module || !sceneArg) {
  console.error('usage: game-check.mjs <web export folder> <GameRunner binary> <module> <scene file> [log file]');
  process.exit(2);
}
const site = path.resolve(siteArg), runner = path.resolve(runnerArg), scene = path.resolve(sceneArg);
const host = process.env.WS_URL_HOST ?? '127.0.0.1';
const secure = process.env.SECURE === '1';

const lines = [];
let failures = 0;
function say(line) { console.log(line); lines.push(line); }
function check(ok, what) { say(`${ok ? 'PASS' : 'FAIL'} ${what}`); if (!ok) failures++; }
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

const types = { '.html': 'text/html', '.js': 'text/javascript', '.mjs': 'text/javascript', '.wasm': 'application/wasm', '.json': 'application/json' };
const page = http.createServer((req, res) => {
  let url = decodeURIComponent(new URL(req.url, 'http://localhost').pathname);
  if (url === '/') url = '/index.html';
  const file = path.join(site, url);
  if (!file.startsWith(site)) { res.writeHead(403); res.end(); return; }
  fs.readFile(file, (err, data) => {
    if (err) { res.writeHead(404); res.end(); return; }
    res.writeHead(200, { 'content-type': types[path.extname(file)] ?? 'application/octet-stream', 'cache-control': 'no-store' });
    res.end(data);
  });
}).listen(0, '127.0.0.1');
await new Promise((r) => page.once('listening', r));
const pagePort = page.address().port;

/** Starts a process and collects its output lines; `waitFor(regex)` resolves with the first match. */
function start(name, args) {
  const child = spawn(runner, args, { stdio: ['ignore', 'pipe', 'pipe'] });
  const output = [];
  const waiters = [];
  const onLine = (line) => {
    output.push(line);
    lines.push(`[${name}] ${line}`);
    for (const w of [...waiters]) { const m = line.match(w.regex); if (m) { waiters.splice(waiters.indexOf(w), 1); w.resolve(m); } }
  };
  for (const stream of [child.stdout, child.stderr]) {
    let buffer = '';
    stream.on('data', (chunk) => {
      buffer += chunk;
      let index;
      while ((index = buffer.indexOf('\n')) >= 0) { onLine(buffer.slice(0, index)); buffer = buffer.slice(index + 1); }
    });
  }
  const exited = new Promise((r) => child.on('exit', (code) => r(code)));
  return {
    child, output, exited,
    waitFor: (regex, ms = 120000) => new Promise((resolve) => {
      const hit = output.map((l) => l.match(regex)).find(Boolean);
      if (hit) return resolve(hit);
      waiters.push({ regex, resolve });
      setTimeout(() => resolve(null), ms);
    }),
  };
}

let tlsArgs = [];
let tmp;
if (secure) {
  tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'acro-game-wss-'));
  const cert = path.join(tmp, 'cert.pem'), key = path.join(tmp, 'key.pem');
  execFileSync('openssl', ['req', '-x509', '-newkey', 'ec', '-pkeyopt', 'ec_paramgen_curve:prime256v1', '-nodes', '-keyout', key, '-out', cert,
    '-days', '2', '-subj', '/CN=localhost', '-addext', 'subjectAltName=DNS:localhost,IP:127.0.0.1,IP:::1'], { stdio: 'ignore' });
  tlsArgs = ['--cert', cert, '--key', key];
}

let browser;
try {
  // The server: UDP and WebSocket on free ports, avatars for every client, no health endpoint.
  const server = start('server', [module, scene, '--server', '--avatars', '--port', '0', '--ws-port', '0', '--no-health', '--duration', '180', ...tlsArgs]);
  const ready = await server.waitFor(/server\.started .* port=(\d+) .*wsPort=(\d+)/);
  check(!!ready, `server started (${ready?.[0] ?? server.output.slice(-3).join(' | ')})`);
  if (!ready) throw new Error('no server');
  const [udpPort, wsPort] = [ready[1], ready[2]];
  const serverURL = `${secure ? 'wss' : 'ws'}://${secure ? 'localhost' : host}:${wsPort}`;

  // The browser: the game's Web export joining over WebSocket, walking on its own (?bot=1).
  browser = await chromium.launch({ channel: 'chromium', args: ['--enable-unsafe-webgpu', ...(secure ? ['--ignore-certificate-errors'] : [])] });
  const context = await browser.newContext({ ignoreHTTPSErrors: true, viewport: { width: 960, height: 540 } });
  const tab = await context.newPage();
  tab.on('console', (msg) => lines.push(`[browser] ${msg.text()}`));
  tab.on('pageerror', (error) => say(`[browser] page error: ${error}`));
  await tab.goto(`http://127.0.0.1:${pagePort}/?server=${encodeURIComponent(serverURL)}&bot=1`);

  // The native client: UDP, walking in a circle, printing how far it saw the others walk.
  const native = start('native', [module, scene, '--connect', `127.0.0.1:${udpPort}`, '--headless', '--bot', '--duration', '30']);

  // The browser's view: its own avatar walking, and the native client's ("Player N" other than its own).
  let net = null;
  const travelled = {};
  const last = {};
  const deadline = Date.now() + 150000;
  while (Date.now() < deadline) {
    const text = await tab.evaluate(() => globalThis.acro?.net ?? null);
    net = text ? JSON.parse(text) : null;
    for (const player of net?.players ?? []) {
      const p = player.position, q = last[player.name];
      if (q) travelled[player.name] = (travelled[player.name] ?? 0) + Math.hypot(p[0] - q[0], p[1] - q[1], p[2] - q[2]);
      last[player.name] = p;
    }
    const others = Object.entries(travelled).filter(([name]) => name !== `Player ${net?.client}`);
    if ((net?.walked ?? 0) >= 3 && others.some(([, m]) => m >= 3)) break;
    await sleep(250);
  }
  const mine = `Player ${net?.client}`;
  const others = Object.entries(travelled).filter(([name]) => name !== mine);
  check((net?.walked ?? 0) >= 3, `browser (${serverURL}) walked its avatar ${net?.walked ?? 0} m (client ${net?.client}, ${net?.snapshots} snapshots, rtt ${net?.rttMs} ms)`);
  check(others.some(([, m]) => m >= 3), `browser saw the native client's avatar walk: ${others.map(([n, m]) => `${n} ${m.toFixed(1)} m`).join(', ') || 'none'}`);
  const nativeExit = await native.exited;
  const seen = native.output.filter((l) => l.startsWith('Seen: '));
  const browserPlayer = seen.map((l) => l.match(/^Seen: (Player \d+) walked ([\d.]+) m/)).find((m) => m && m[1] === mine);
  check(!!browserPlayer && Number(browserPlayer[2]) >= 3, `native UDP client saw the browser's avatar (${mine}) walk: ${seen.join('; ') || native.output.slice(-3).join(' | ')}`);
  check(nativeExit === 0, `native client exited ${nativeExit}`);
  const joined = server.output.filter((l) => /client\.connected/.test(l));
  check(joined.some((l) => /transport=websocket/.test(l)) && joined.some((l) => /transport=udp/.test(l)), `server had a WebSocket and a UDP client: ${joined.join('; ')}`);

  // A graceful stop closes the browser's WebSocket (1001) and the page reports the disconnect.
  server.child.kill('SIGTERM');
  const serverExit = await server.exited;
  check(serverExit === 0, `server stopped with ${serverExit}`);
  let closed = null;
  const closeDeadline = Date.now() + 15000;
  while (Date.now() < closeDeadline) {
    const text = await tab.evaluate(() => globalThis.acro?.net ?? null);
    const state = text ? JSON.parse(text) : null;
    if (state?.state === 'disconnected') { closed = state; break; }
    await sleep(200);
  }
  const closeLine = lines.find((l) => l.startsWith('[browser]') && /closed \(1001/.test(l));
  check(!!closed, `browser saw the server go: ${closed?.reason ?? 'no'}${closeLine ? ` (${closeLine})` : ''}`);
  await tab.screenshot({ path: path.join(os.tmpdir(), 'acro-game-check.png') }).catch(() => {});
} catch (error) {
  say(`FAIL ${error}`);
  failures++;
} finally {
  await browser?.close();
  page.close();
  if (tmp) fs.rmSync(tmp, { recursive: true, force: true });
  if (logFile) fs.writeFileSync(logFile, lines.join('\n') + '\n');
}
say(failures === 0 ? 'Game WebSocket check passed' : `Game WebSocket check: ${failures} failure(s)`);
process.exit(failures === 0 ? 0 : 1);
