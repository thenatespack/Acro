import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAudio
@testable import EngineAssets

// Sampled music instruments: zone files and checks, pitch and sample-rate conversion, stereo,
// loops and one-shots, zone choice by key and velocity, sampled drum kits with synth fallback,
// missing samples falling back to the synth, the importer's sample dependencies (hot reload) and
// cooking a song's samples into a pack. Samples are made in code (short sines).

/// Sample files in memory, by path.
struct MusicSampleTestsSource: MusicSampleSource {
    var files: [String: Data]
    func data(forPath path: String) -> Data? { files[path] }
}

/// `seconds` of a sine at `hz`, sampled at `rate`.
func musicSampleTestsSine(hz: Double, seconds: Double, rate: Int, amplitude: Float = 0.8) -> [Float] {
    (0..<Int(seconds * Double(rate))).map { amplitude * Float(sin(2 * Double.pi * hz * Double($0) / Double(rate))) }
}

/// Positive-going zero crossings per second of the left channel between `from` and `to` seconds.
func musicSampleTestsFrequency(_ stereo: [Float], rate: Int, from: Double, to: Double) -> Double {
    let a = Int(from * Double(rate)), b = Int(to * Double(rate))
    var crossings = 0
    var first = -1, last = -1
    for i in (a + 1)..<b where stereo[2 * (i - 1)] < 0 && stereo[2 * i] >= 0 {
        crossings += 1
        if first < 0 { first = i }
        last = i
    }
    guard crossings > 1 else { return 0 }
    return Double(crossings - 1) / (Double(last - first) / Double(rate))
}

/// A one-bar song with one sustained note on a sampled track (no reverb or echo, so the pitch reads cleanly).
func musicSampleTestsSong(note: String = "E5", samples: MusicSampler?, instrument: String = "keys", sampleRate: Int = 44100) -> MusicBuild {
    let track = MusicTrack(name: "MusicSampleTestsKeys", instrument: instrument, pattern: MusicPattern(kind: "none"), reverb: 0, delay: 0,
                           samples: samples)
    let section = MusicSection(name: "a", bars: 1, progression: "I",
                               tracks: ["MusicSampleTestsKeys": MusicSectionTrack(notes: [MusicNote(pitch: note, start: 0, length: 3.5)], replace: true)])
    return MusicBuild(tempo: 120, sections: [section], tracks: [track], master: MusicMaster(reverbMix: 0, delayMix: 0), sampleRate: sampleRate)
}

@Suite struct MusicSampleTests {
    @Test func zonesReadFromObjectsPathsAndNumbers() throws {
        let json = #"{"zones": ["Sounds/a.wav", {"sample": "Sounds/b.wav", "root": 69, "low": "C4", "high": 72, "loopStart": 10}],"#
            + #" "drums": {"kick": "Sounds/kick.wav"}}"#
        let sampler = try JSONDecoder().decode(MusicSampler.self, from: Data(json.utf8))
        #expect(sampler.zones?[0] == MusicSampleZone(sample: "Sounds/a.wav"))
        let b = try #require(sampler.zones?[1])
        #expect(b.rootMIDI == 69 && b.lowMIDI == 60 && b.highMIDI == 72)
        #expect(b.loops, "loop points turn looping on")
        #expect(MusicSampleZone(sample: "x.wav").rootMIDI == 60 && !MusicSampleZone(sample: "x.wav").loops)
        #expect(sampler.drums?["kick"]?.sample == "Sounds/kick.wav")
        #expect(sampler.samplePaths == ["Sounds/a.wav", "Sounds/b.wav", "Sounds/kick.wav"])
        // Round trip through a song file.
        var song = musicSampleTestsSong(samples: sampler)
        #expect(try MusicBuild.decode(song.fileData()) == song)
        // Problems that don't need the files.
        song.tracks[0].samples = MusicSampler(zones: [MusicSampleZone(sample: "", root: "H9", low: "C5", high: "C4", loopStart: 9, loopEnd: 3)],
                                              drums: ["cowbell": "a.wav"])
        let problems = song.problems().joined(separator: "\n")
        #expect(problems.contains("no sample file"))
        #expect(problems.contains("root \"H9\""))
        #expect(problems.contains("low is above high"))
        #expect(problems.contains("loopEnd must be after loopStart"))
        #expect(problems.contains("\"cowbell\" isn't a drum"))
    }

    @Test func aSingleSampleIsRepitchedAndResampled() throws {
        // A 440 Hz sine recorded at 22 kHz (50 frames a cycle, so the loop is seamless), played as E5 at 44.1 kHz.
        let wav = WAVWriter.encode(musicSampleTestsSine(hz: 440, seconds: 1, rate: 22000), channelCount: 1, sampleRate: 22000)
        let source = MusicSampleTestsSource(files: ["Sounds/MusicSampleTestsA4.wav": wav])
        let sampler = MusicSampler(zones: [MusicSampleZone(sample: "Sounds/MusicSampleTestsA4.wav", root: "A4", loop: true)])
        let renderer = MusicRenderer(build: musicSampleTestsSong(note: "E5", samples: sampler), samples: source)
        #expect(renderer.sampleWarnings.isEmpty)
        let out = renderer.renderAll()
        let hz = musicSampleTestsFrequency(out, rate: 44100, from: 0.2, to: 1.5)
        #expect(abs(hz - MusicPitch.frequency(76).double) / 659.255 < 0.005, "E5 is 659 Hz, got \(hz)")
        #expect(out.map(abs).max() ?? 0 > 0.05)
        // Tuning in cents moves it: +100 cents plays a semitone higher (F5).
        let tuned = MusicSampler(zones: [MusicSampleZone(sample: "Sounds/MusicSampleTestsA4.wav", root: "A4", loop: true, tune: 100)])
        let higher = MusicRenderer(build: musicSampleTestsSong(note: "E5", samples: tuned), samples: source).renderAll()
        #expect(abs(musicSampleTestsFrequency(higher, rate: 44100, from: 0.2, to: 1.5) - 698.46) / 698.46 < 0.005)
        // Deterministic.
        #expect(MusicRenderer(build: musicSampleTestsSong(note: "E5", samples: sampler), samples: source).renderAll() == out)
    }

    @Test func stereoSamplesKeepTheirSides() throws {
        let left = musicSampleTestsSine(hz: 441, seconds: 0.5, rate: 44100)
        var interleaved = [Float](repeating: 0, count: left.count * 2)
        for i in left.indices { interleaved[2 * i] = left[i] }
        let source = MusicSampleTestsSource(files: ["MusicSampleTestsLeft.wav": WAVWriter.encode(interleaved, channelCount: 2, sampleRate: 44100)])
        let sampler = MusicSampler(zones: [MusicSampleZone(sample: "MusicSampleTestsLeft.wav", root: "A4", loop: true)])
        let out = MusicRenderer(build: musicSampleTestsSong(note: "A4", samples: sampler, sampleRate: 22050), samples: source).renderAll()
        var l: Float = 0, r: Float = 0
        for i in 0..<(out.count / 2) { l += abs(out[2 * i]); r += abs(out[2 * i + 1]) }
        #expect(l > 0 && r < l * 0.01, "left \(l), right \(r)")
    }

    @Test func missingSamplesFallBackToTheSynthPreset() throws {
        let synthOnly = musicSampleTestsSong(samples: nil, sampleRate: 22050)
        let missing = musicSampleTestsSong(samples: MusicSampler(zones: [MusicSampleZone(sample: "Nowhere/MusicSampleTestsGone.wav")]), sampleRate: 22050)
        let renderer = MusicRenderer(build: missing, samples: MusicSampleTestsSource(files: [:]))
        #expect(renderer.sampleWarnings.contains { $0.contains("MusicSampleTestsGone.wav") && $0.contains("not found") })
        #expect(renderer.renderAll() == MusicRenderer(build: synthOnly).renderAll())
        // A file that isn't audio is a warning too.
        let junk = MusicRenderer(build: missing, samples: MusicSampleTestsSource(files: ["Nowhere/MusicSampleTestsGone.wav": Data("nope".utf8)]))
        #expect(junk.sampleWarnings.contains { $0.contains("can't be decoded") })
    }

    @Test func zonesArePickedByKeyAndVelocity() throws {
        let data = MusicSampleData(left: [Float](repeating: 0.1, count: 64), sampleRate: 44100)
        func zone(_ low: String, _ high: String, _ vlow: Int? = nil, _ vhigh: Int? = nil) -> MusicLoadedZone {
            MusicLoadedZone(zone: MusicSampleZone(sample: "x", root: low, low: low, high: high, velocityLow: vlow, velocityHigh: vhigh), data: data, tweaks: nil)
        }
        let playback = MusicSamplerPlayback(zones: [zone("C3", "B3"), zone("C4", "B4", 0, 63), zone("C4", "B4", 64, 127), zone("C5", "C6")])
        #expect(playback.zones(for: 50, velocity: 0.8) == [0])
        #expect(playback.zones(for: 62, velocity: 0.3) == [1])
        #expect(playback.zones(for: 62, velocity: 0.9) == [2])
        #expect(playback.zones(for: 30, velocity: 0.5) == [0], "below every zone: the nearest")
        #expect(playback.zones(for: 100, velocity: 0.5) == [3], "above every zone: the nearest")
        // Overlapping zones layer.
        let layered = MusicSamplerPlayback(zones: [zone("C0", "C8"), zone("C4", "C5")])
        #expect(layered.zones(for: 64, velocity: 0.5) == [0, 1])
    }

    @Test func oneShotsEndAndLoopsSustain() {
        let data = MusicSampleData(left: musicSampleTestsSine(hz: 1000, seconds: 0.01, rate: 44100), sampleRate: 44100)
        var out = [Float](repeating: 0, count: 4096 * 2), rev = [Float](repeating: 0, count: 4096), del = [Float](repeating: 0, count: 4096)
        func play(_ zone: MusicSampleZone) -> Bool {
            var voice = MusicSampleVoice(zone: MusicLoadedZone(zone: zone, data: data, tweaks: nil), synth: MusicSampler.baseSynth, midi: 60,
                                         velocity: 1, holdSeconds: 1, sampleRate: 44100, gainL: 1, gainR: 1, sendReverb: 0, sendDelay: 0)
            out.withUnsafeMutableBufferPointer { o in
                rev.withUnsafeMutableBufferPointer { r in
                    del.withUnsafeMutableBufferPointer { d in voice.render(into: o.baseAddress!, reverb: r.baseAddress!, delay: d.baseAddress!, offset: 0, frames: 4096) }
                }
            }
            return voice.finished
        }
        #expect(play(MusicSampleZone(sample: "x")), "a 441-frame one-shot is over within 4096 frames")
        #expect(!play(MusicSampleZone(sample: "x", loop: true)), "a loop keeps sounding while the note is held")
    }

    @Test func drumKitsMixSamplesAndSynthDrums() throws {
        // A low thump for the kick; the snare and hats stay synthesized.
        var thump = musicSampleTestsSine(hz: 55, seconds: 0.3, rate: 22050)
        for i in thump.indices { thump[i] *= exp(-Float(i) / 2000) }
        let source = MusicSampleTestsSource(files: ["Drums/MusicSampleTestsKick.wav": WAVWriter.encode(thump, channelCount: 1, sampleRate: 22050)])
        var song = MusicBuild(tempo: 120, sections: [MusicSection(name: "a", bars: 1, progression: "I")],
                              tracks: [MusicTrack(name: "MusicSampleTestsDrums", instrument: "drums", pattern: MusicPattern(kind: "drums", style: "rock"))],
                              sampleRate: 22050)
        let synth = MusicRenderer(build: song).renderAll()
        song.tracks[0].samples = MusicSampler(drums: ["kick": "Drums/MusicSampleTestsKick.wav"])
        let sampled = MusicRenderer(build: song, samples: source)
        #expect(sampled.sampleWarnings.isEmpty)
        let out = sampled.renderAll()
        #expect(out != synth)
        #expect(out.map(abs).max() ?? 0 > 0.05)
        // A drum whose sample is missing plays the synth drum, with a warning.
        song.tracks[0].samples = MusicSampler(drums: ["kick": "Drums/MusicSampleTestsNone.wav"])
        let fallback = MusicRenderer(build: song, samples: source)
        #expect(fallback.sampleWarnings.contains { $0.contains("synth kick") })
        #expect(fallback.renderAll() == synth)
    }

    @Test func samplesAreCachedByContent() throws {
        let a = WAVWriter.encode(musicSampleTestsSine(hz: 440, seconds: 0.05, rate: 8000), channelCount: 1, sampleRate: 8000)
        let b = WAVWriter.encode(musicSampleTestsSine(hz: 880, seconds: 0.05, rate: 8000), channelCount: 1, sampleRate: 8000)
        let path = "MusicSampleTestsCache-\(UUID().uuidString).wav"
        let first = try MusicSampleLibrary.sample(path, source: MusicSampleTestsSource(files: [path: a])).get()
        #expect(try MusicSampleLibrary.sample(path, source: MusicSampleTestsSource(files: [path: a])).get() === first)
        let changed = try MusicSampleLibrary.sample(path, source: MusicSampleTestsSource(files: [path: b])).get()
        #expect(changed !== first, "a changed file decodes again")
    }

    // MARK: Assets

    @MainActor @Test func importerTracksSamplesAndWarnsWhenMissing() throws {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("MusicSampleTests-\(UUID().uuidString)", isDirectory: true)
        let project = try Project.create(at: url, name: "Samples")
        defer { try? FileManager.default.removeItem(at: url) }
        let db = AssetDatabase(project: project)
        db.refresh()
        let wavURL = project.url(forAssetPath: "Sounds/MusicSampleTestsTone.wav")
        try FileManager.default.createDirectory(at: wavURL.deletingLastPathComponent(), withIntermediateDirectories: true)
        try WAVWriter.encode(musicSampleTestsSine(hz: 440, seconds: 0.2, rate: 22000), channelCount: 1, sampleRate: 22000).write(to: wavURL)
        db.refresh()
        let sampler = MusicSampler(zones: [MusicSampleZone(sample: "Sounds/MusicSampleTestsTone.wav", root: "A4", loop: true)])
        let id = try db.createMusicBuild(musicSampleTestsSong(note: "A4", samples: sampler, sampleRate: 22050), at: "Music/Deep/Song.music")
        let path = "Music/Deep/Song.music"
        #expect(db.record(id)?.importError == nil)
        // Rendering through the file finds the sample in the project's Assets folder.
        let songURL = project.url(forAssetPath: path)
        let decoder = try #require(try AudioFile.decoder(contentsOf: songURL) as? MusicDecoder)
        #expect(decoder.renderer.sampleWarnings.isEmpty)
        let before = decoder.renderer.renderAll()
        // Changing the sample reimports the song (hot reload) and the next render plays the new sound.
        let revision = db.revision(of: id)
        try WAVWriter.encode(musicSampleTestsSine(hz: 660, seconds: 0.2, rate: 22000), channelCount: 1, sampleRate: 22000).write(to: wavURL)
        db.refresh()
        #expect(db.revision(of: id) > revision, "the song depends on its samples")
        let after = MusicRenderer(build: try #require(db.musicBuild(of: id)), samples: db.musicSampleSource).renderAll()
        #expect(after != before)
        // A missing sample is an import warning.
        try FileManager.default.removeItem(at: wavURL)
        let report = db.refresh()
        #expect(report.warnings.contains { $0.hasPrefix(path) && $0.contains("MusicSampleTestsTone.wav") && $0.contains("not found") })
    }

    @MainActor @Test func cookedPacksShipASongsSamples() throws {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("MusicSampleTests-\(UUID().uuidString)", isDirectory: true)
        let project = try Project.create(at: url, name: "Samples")
        defer { try? FileManager.default.removeItem(at: url) }
        let db = AssetDatabase(project: project)
        let wavURL = project.url(forAssetPath: "Sounds/MusicSampleTestsPacked.wav")
        try FileManager.default.createDirectory(at: wavURL.deletingLastPathComponent(), withIntermediateDirectories: true)
        try WAVWriter.encode(musicSampleTestsSine(hz: 440, seconds: 0.1, rate: 22000), channelCount: 1, sampleRate: 22000).write(to: wavURL)
        db.refresh()
        let sampler = MusicSampler(zones: [MusicSampleZone(sample: "Sounds/MusicSampleTestsPacked.wav", root: "A4", loop: true)])
        let id = try db.createMusicBuild(musicSampleTestsSong(note: "A4", samples: sampler, sampleRate: 22050), at: "Music/Packed.music")
        let sceneURL = project.url(forAssetPath: "Scenes/Main.scene")
        try FileManager.default.createDirectory(at: sceneURL.deletingLastPathComponent(), withIntermediateDirectories: true)
        try World().save().write(to: sceneURL)
        db.scan()
        let report = try AssetCooker.plan(database: db, options: CookOptions(scenes: ["Scenes/Main.scene"], include: ["Music/Packed.music"]))
            .run(to: url.appendingPathComponent("out"))
        let pack = try AssetPack(url: URL(fileURLWithPath: report.packPath))
        #expect(pack.manifest.assets.contains { $0.path == "Sounds/MusicSampleTestsPacked.wav" }, "the sample ships with the song")
        let mounted = AssetDatabase(mounting: pack)
        let decoder = try MusicDecoder(data: mounted.fileData(of: id), samples: mounted.musicSampleSource)
        #expect(decoder.renderer.sampleWarnings.isEmpty)
        #expect(PackMusicSampleSource(pack: pack).data(forPath: "Assets/Sounds/MusicSampleTestsPacked.wav") != nil)
    }
}

extension Float {
    fileprivate var double: Double { Double(self) }
}
