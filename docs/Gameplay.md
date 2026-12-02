# Gameplay systems

Gameplay building blocks that live in `EngineScene/Gameplay` (components and world API) and
`Engine/Gameplay` (the play-mode systems `world.addGameplay` installs). Damage, hitboxes and
interaction are described in [Tools.md](../Tools.md) ("Combat and interaction"); this page covers
stats and abilities.

## Stats, attributes and modifiers (ACRO_NEEDS 7)

An `Attributes` component gives an entity named stats (Strength, Agility, crit rating,
resistances…), modifiers from many sources (gear, auras, talents), derived stats by formula
(attack power from Strength) and resource pools (mana, rage, energy, focus, runes, heat, steam).
Sources: `EngineScene/Gameplay/Attributes.swift`, `StatFormula.swift`,
`EngineAssets/Assets/StatTable.swift`, tools in `EditorCore/EditorAttributeCommands.swift`, tests
in `AttributesTests` and `AttributeToolsTests`.

### Stat tables

Stats are defined in a data table: a `.table` file (see the Data Table Builder in
[Builders.md](Builders.md)) with a number column `base` and a text column `formula` is a stat
table. Each row is a stat named by its id:

| id | base | min | max | category | display | formula | visibility |
|---|---|---|---|---|---|---|---|
| strength | 10 | 0 | | primary | Strength | | owner |
| agility | 10 | 0 | | primary | Agility | | owner |
| attackPower | 0 | 0 | | offense | Attack Power | `strength * 2 + agility` | owner |
| critChance | 5 | 0 | 75 | offense | Critical Strike % | `base + agility / 20 + critRating / 45` | owner |
| maxHealth | 50 | 1 | | defense | Health | `base + stamina * 10 + level * 5` | everyone |

Every column but `base` and `formula` is optional. `min` / `max` are number columns (an empty cell
means no limit), `category` and `display` text or enum (`display` is the name shown to players;
empty uses the id), `visibility` is `owner` (the default) or `everyone` (see Replication below).
Edit it in the Data Table tab or with the `table.*` tools; `attributes.newTable` writes a starter
table with primary stats, derived offense and defense stats, mana and a fire resistance.

Problems are warnings, shown at import, in the Data Table tab's problem list and in `table.*` and
`attributes.*` results: a formula that doesn't parse (with the character position), a formula
that reads a stat that isn't in the table (it reads 0 unless the entity sets that stat), stats
whose formulas form a cycle (`'a' → 'b' → 'a'`; their formulas are ignored and they use their
base, and stats that read them are still computed after them), a formula that reads its own stat
(use `base`), two stats with one name, min above max, an unknown visibility.

An entity can also list stats on the component (`Attributes.stats`); one with a table stat's name
replaces it, others are added.

### Formulas

A small expression language over numbers and other stats. It has no assignments, loops, strings
or calls into game code; it only reads the values it is handed, so formulas from data files are
safe to evaluate on a server.

- Numbers (`2`, `0.5`, `1e3`), stat names (letters, digits, `_` and `.`; names with spaces in
  brackets: `[crit rating]`), and `base`: this stat's own base value (the entity's, else the
  table's).
- Operators, loosest first: `||`, `&&`, comparisons `< <= > >= == !=` (1 or 0), `+ -`, `* / %`,
  unary `- + !`, `^` (right-associative and tighter than unary minus: `-2^2` is -4).
- Functions: `min(a, b, …)`, `max(a, b, …)`, `clamp(x, lo, hi)`, `floor`, `ceil`, `round`, `abs`,
  `sqrt`, `pow(a, b)`, `lerp(a, b, t)`, `if(condition, then, else)`.
- Division or remainder by zero gives 0, and any non-finite result (overflow, the square root of a
  negative) gives 0, so a formula always yields a finite number. Limits: 2,000 characters, nesting
  64 deep, 500 parts.

The sheet orders stats so every formula's inputs are computed first (`StatSheet.order`).

### Modifiers and the order they apply in

A `StatModifier` has a `stat`, a `kind`, a `value`, a `source` (what it comes from:
`"item:sword"`, `"aura:battleShout"`), a `priority` (overrides only) and a tooltip `label`. A
stat's value is computed as:

1. **Start:** the stat's formula, if it has one (where `base` is the base), else its base (the
   entity's `Attributes.base` value, else the table's).
2. **Add:** plus every `add` modifier's value.
3. **Percent:** times (1 + the sum of every `percent` modifier / 100). Percents of one stat add up:
   +10% and +20% make +30%.
4. **Multiply:** times every `multiply` modifier's value. Multipliers multiply: ×1.5 and ×2 make ×3.
5. **Override:** if there are `override` modifiers, the one with the highest `priority` replaces the
   result (on a tie, the one added last).
6. **Clamp** to the stat's `min` / `max`.

Derived stats read the final values of the stats they depend on, so +10 Strength from a sword
raises attack power through its formula, and a +20% attack power aura applies on top of that.
`World.statBreakdown` lists how a value came about for tooltips: `Base 80`, `+20 Sword`,
`+50% Battle Shout`, `×2 Enrage`, `= 300`.

### Resource pools

`Attributes.pools` lists `ResourcePool`s: `name`, `current`, `max` (or `maxStat`, a stat giving
the maximum), `regen` rules and `visibility` (`everyone` by default). When the maximum changes, a
full pool stays full and any other keeps its amount (clamped). Each `ResourceRegen` rule:

| Key | Meaning |
|---|---|
| `amount` / `amountStat` | Per second, or per tick with an `interval`; or a stat giving it (mana regen from Spirit) |
| `percentOfMax` | The amount is a percentage of the pool's max |
| `toward` | Decay: move toward this value (rage to 0) instead of filling toward max |
| `when` | `always`, `inCombat` or `outOfCombat` (`Attributes.inCombat`, which game code sets) |
| `interval` | Seconds between discrete ticks (runes: 1 every 10 s); 0 is continuous |
| `delay` | Seconds after the last spend before it runs (the "five second rule") |

```json
"pools": [
  {"name": "mana", "maxStat": "maxMana", "regen": [{"amountStat": "manaRegen", "when": "outOfCombat", "delay": 5}]},
  {"name": "rage", "current": 0, "max": 100, "regen": [{"amount": 2, "toward": 0, "when": "outOfCombat"}]},
  {"name": "energy", "max": 100, "regen": [{"amount": 10}]},
  {"name": "runes", "max": 6, "regen": [{"amount": 1, "interval": 10}]},
  {"name": "heat", "current": 0, "max": 100, "regen": [{"amount": 15, "toward": 0}]}
]
```

`world.spend(30, of: "mana", from: hero)` takes the amount only if there is that much and returns
false, changing nothing, otherwise (or without that pool); `world.gain(_:of:to:)` adds up to the
maximum and returns what it added.

### Health

`Health` keeps working on its own. With `Attributes.healthMaxStat` set (`"maxHealth"`),
`Health.max` follows that stat (full health stays full, hurt health keeps its amount, the dead
stay dead), and `Attributes.resistanceStats` maps damage types to stats that set
`Health.resistances` (`{"fire": "fireDamageTaken"}`; the value is the damage multiplier, so a
formula like `1 - fireResistance / 400` turns a rating into one).

### Code

```swift
// A hero reading the project's stat table.
let hero = world.spawn(Transform(), Health(),
                       Attributes(table: "Data/stats.table", base: ["strength": 14],
                                  pools: [ResourcePool(name: "mana", maxStat: "maxMana")],
                                  healthMaxStat: "maxHealth"))

// Equip: add the item's modifiers under one source. Buff: the same for an aura.
world.addModifiers([.add("strength", 10, source: "item:sword", label: "Sword of Doom"),
                    .add("attackPower", 15, source: "item:sword")], to: hero)
world.addModifier(.percent("attackPower", 20, source: "aura:battleShout"), to: hero)
let attackPower = world.stat("attackPower", of: hero)          // recomputed at once
let tooltip = world.statBreakdown("attackPower", of: hero)?.lines

// Unequip / aura ends: every modifier of that source goes.
world.removeModifiers(source: "item:sword", from: hero)

// Costs.
if world.spend(30, of: "mana", from: hero) { castFireball() }
world.modifyAttributes(hero) { $0.inCombat = true }
```

`world.addGameplay` (the editor's play mode, `ScenePlayback`) adds the "attributes" system
(`.update`): it recomputes entities whose inputs changed (base values, modifiers, the table after
a hot reload), runs regen, writes `Health` and keeps `VisibleStats` up to date. It also points the
world at the project's stat tables (`World.useStatTables(from:)`); a world without one can set
`world.attributeState.tableSheet` itself. The world API (`addModifier(s)`,
`removeModifiers(source:)`, `setBaseStat`, `modifyAttributes`, `spend`, `gain`) recomputes at
once. `world.attributeWarnings(of:)` lists an entity's problems (the sheet's, modifiers on stats
that don't exist, unknown pool or health stats, a table that can't be read).

### Replication

Server-authoritative: the server computes, clients show what they are sent. Two components carry
the values, and each says who it is for (`ReplicationScoped.replicationAudience`):

- `Attributes` is **owner-only** (`.owner`): the full sheet, base values, modifiers with their
  sources (tooltips) and every pool. Only the owning client needs it.
- `VisibleStats` is for **everyone** (`.everyone`): the stats whose definition has
  `visibility: everyone` and the pools marked `everyone` (health and power bars, nameplates, a
  target frame). The "attributes" system writes it from `Attributes`.

List both in the entity's `Replicated.components` (with `Health` for health bars). Today every
client receives everything replicated: per-client filtering is the interest-management item
(ACRO_NEEDS 2), which will read `Replicated.audience(ofComponent:)` and send `.owner` components
only to the owning client. A client without the stat table keeps the replicated values (an entity
whose table can't be read is never recomputed); one with it computes the same values.

`AttributesTests.serverAndClientAgreeAfterEquipBuffAndUnequip` runs a server and a client in
process over a lossy loopback link (50 ms, 5% loss, jitter, duplication): the client sees the same
derived values, modifiers, `VisibleStats` and `Health.max` after an item and an aura are added and
after the item is removed. Components use the keyed binary coder: that hero's `Attributes` (two
modifiers, one pool, nine stats) is 620 bytes and is sent again whenever it changes (a
regenerating pool changes it every snapshot), its `VisibleStats` 76 bytes.

### Tools

`attributes.get` (values, base values, modifiers and sources, pools, `VisibleStats`, Health,
breakdowns and warnings), `attributes.set` (base values, table, in combat, pool amounts),
`attributes.addModifier` (one or more; `replaceSource` re-equips), `attributes.removeModifiers`
(by source and/or stat), `attributes.spend` / `attributes.gain` and `attributes.newTable`. In
edit mode the changes are undo steps; while playing they change the live world, so an agent can
equip, buff and check numbers in a playtest. See [MCPTools.md](MCPTools.md).

## Abilities, casting and auras (ACRO_NEEDS 8)

Abilities are data: an `.ability` file says what casting costs, how long it takes, what it hits
and what it does; auras (buffs and debuffs) live in the ability's file or in `.aura` files. The
runtime casts them with cast bars, global cooldowns, cooldowns and charges, pushback, interrupts
with school lockouts and movement cancelling casts, flies projectiles, ticks damage and healing
over time, stacks and refreshes auras, applies diminishing returns to crowd control, runs pets,
and writes a combat log line for everything. A server runs it authoritatively; clients predict the
cast start and the global cooldown (see Networking below). Sources: `EngineScene/Gameplay/Abilities/`
(`AbilityDefinition.swift` the format, `AbilityRuntime.swift` casting, `AbilityEffects.swift`,
`Auras.swift`, `Pets.swift`, `AbilityComponents.swift`, `CombatLogText.swift`),
`EngineAssets/Assets/AbilityImporter.swift`, `EngineNet/Net/AbilityNet.swift`, the tab and tools in
`EditorBuildersLogic/` (`AbilityWorkspace.swift`, `EditorAbilityCommands.swift`,
`AbilityExamples.swift`), Visual Script nodes in `Engine/VisualScript/VisualScriptAbilityNodes.swift`.
Tests: `AbilitiesTests`, `AbilityNetTests`, `AbilityToolsTests`.

### The `.ability` file

Every key is optional; files list only what differs from the defaults. Frost Bolt:

```json
{
  "name": "Frost Bolt",
  "school": "frost",
  "cost": [{"pool": "mana", "amount": 20}],
  "castTime": 1.5,
  "range": 30,
  "targeting": {"type": "unit"},
  "projectile": {"speed": 20},
  "effects": [
    {"type": "damage", "amount": 30, "formula": "amount + spellPower * 0.8"},
    {"type": "applyAura", "aura": "chilled"}
  ],
  "auras": [
    {"id": "chilled", "name": "Chilled", "duration": 8, "harmful": true, "dispelType": "magic",
     "crowdControl": "slow", "modifiers": [{"stat": "moveSpeed", "kind": "percent", "value": -50}]}
  ],
  "ranks": [{"level": 10, "cost": [{"pool": "mana", "amount": 30}], "amounts": [45]}]
}
```

| Key | Default | Meaning |
|---|---|---|
| `name`, `description`, `icon` | | Shown in tools, logs and UI |
| `school` | `physical` | Damage school of its damage effects (a `Health` resistance / damage type), what an interrupt locks out, and what silence blocks (every school but physical) |
| `cost` | none | `[{pool, amount, percentOfMax}]`: any resource pool of the caster's `Attributes` (mana, rage, energy, comboPoints…). One object instead of a list is accepted |
| `cooldown` | 0 | Seconds before it can be cast again; with `charges` > 1 the time to regain one charge |
| `charges` | 1 | Uses that recharge one at a time |
| `gcdCategory`, `gcd` | `global`, the caster's | The global cooldown it starts and waits for; `none` (or empty) is off the GCD. `gcd` overrides the length (`Caster.globalCooldown`, 1.5 s) |
| `castTime` | 0 | Seconds of casting (a cast bar); 0 is instant |
| `channel`, `ticks` | 0, 1 | A channel: the effects land `ticks` times, evenly over `channel` seconds |
| `range`, `minRange` | 30, 0 | Meters to the target or aimed point (0 range: no limit) |
| `targeting` | `{type: unit}` | `type`: `self`, `unit` (an enemy), `friendlyUnit` (yourself when none is given), `ground` (an aimed point, `radius`), `cone` (`angle` degrees, `range` long), `line` (`width`, `range` long); `radius` on a unit ability splashes around the target; `maxTargets` (nearest first); `affects` enemies / allies / all |
| `requirements` | none | Conditions; every set field must hold: `pool` or `stat` with `min` / `max` (on `caster` or `target`), `behindTarget`, `aura` (+ `missing`, `on`), `stance`, `form`, `flag` (the caster's `Caster.stance` / `.form` / `.flags`), `targetHealthBelow` (%), `message` |
| `interruptible` | true | Interrupts can stop it |
| `pushback` | 0.5 | Seconds each hit takes back from a cast (a channel loses that much), at most 2 per cast |
| `castWhileMoving` | false | Moving doesn't cancel it |
| `projectile` | none | `{speed, prefab}`: the effects fly to the target at `speed` m/s first (homing), drawn with `prefab` |
| `effects` | none | What it does, in order (below) |
| `auras` | none | Auras its effects (and other files) apply by `id` (below) |
| `ranks` | none | Ranks 2, 3…: `level` needed (the `level` stat), and `cost`, `castTime`, `cooldown`, `range`, `amounts` (per effect) overrides; rank n applies ranks 2…n in order. Formulas can read `rank` |

Effects (`type` plus the keys it uses; `on: caster` targets the caster instead, `chance` is a
percentage, rolled from a seeded generator):

| Type | Keys | Does |
|---|---|---|
| `damage` | `amount`, `formula`, `school` | Damage through `World.applyDamage` (team rules, invulnerability, `Health.resistances` of the school) |
| `heal` | `amount`, `formula` | Heals up to max (overhealing logged) |
| `applyAura` | `aura`, `stacks` | An aura id in this file, or a `.aura` path |
| `resource` | `pool`, `amount`, `formula` | Gives (or with a negative amount takes) a pool's resource |
| `knockback` | `distance` | Pushes the unit away from the caster (moves its `Transform`) |
| `teleport` | `to`, `distance` | Moves the caster: `aim` (the ground point), `forward`, `behindTarget`, `target` |
| `interrupt` | `lockout` (4) | Stops the target's interruptible cast and locks its school out |
| `dispel` | `dispelType`, `count` | Removes debuffs from friends, buffs from enemies, of that dispel type (empty: any dispellable) |
| `taunt` | `duration` | Logs a taunt and records it (`World.tauntedBy`); threat tables are item 9 |
| `summon` | `prefab`, `duration`, `pet` | Spawns the prefab (or a plain unit) next to the caster on its team; with `pet` or a duration a `Pet` |
| `triggerAbility` | `ability`, `rank` | Runs another ability's effects on the same target at once (no cost, cast time or cooldown; at most 8 deep) |

`formula` uses the stat formula language (see Formulas above) over the caster's stats and pools'
current amounts, plus `amount`, `rank` and `stacks`: `"comboPoints * 12"`,
`"amount + spellPower * 0.8"`. Amounts of aura ticks are taken when the aura lands.

### Auras

An aura in an ability's `auras` (with an `id`) or a `.aura` file (the same keys) is a buff or
debuff:

| Key | Default | Meaning |
|---|---|---|
| `duration` | 10 | Seconds (0: until removed or dispelled) |
| `period`, `tick` | 0, none | Every `period` seconds the `tick` effects (damage, heal, resource) run, times the stacks: damage and healing over time |
| `harmful` | true | A debuff (dispelled from friends) or a buff (dispelled from enemies) |
| `dispelType` | none | magic, curse, poison, disease… (empty: can't be dispelled) |
| `maxStacks` | 1 | Reapplying adds stacks up to this |
| `refresh` | `duration` | Reapplying resets the duration (`duration`), adds it up to 130% (`pandemic`), adds it (`add`) or leaves it (`none`) |
| `stacking` | `perCaster` | One copy per caster, or one `shared` copy whoever casts it |
| `modifiers` | none | `[{stat, kind, value, perStack}]`: stat modifiers on the unit's `Attributes` while it is on, with the aura as their source (`aura:<key>@<id>`, labelled with its name in breakdowns); add and percent values multiply by the stacks unless `perStack` is false |
| `crowdControl` | none | `stun` (no moving, casting or acting), `root` (no moving), `silence` (no non-physical abilities), `fear` (no acting; breaks on damage by default), `slow` (its modifiers slow) |
| `breakOnDamage` | fear: true | Removed when the unit takes damage |

Stuns, fears and silences (of spells) stop the unit's cast. Crowd control on players
(`Caster.player`; `abilities.diminishingReturnsOnAll` for every unit) has **diminishing returns**
per category: the 1st lasts its full duration, the 2nd half, the 3rd a quarter, the 4th is
immune (logged as `auraImmune`), until the category's window resets 18 s after the last one ends
(`abilities.diminishingWindow`). `world.crowdControl(on:)` lists what is on a unit, and
`world.movementMultiplier(of:)` is what movement code should multiply speed by: 0 when stunned,
rooted or feared, else the percent and multiply modifiers of auras on the speed stat
(`abilities.speedStat`, `moveSpeed`): Chilled gives 0.5.

### Casting

```swift
let mage = world.spawn(Transform(), Health(max: 100, team: "players"),
                       Caster(abilities: [KnownAbility("Spells/FrostBolt.ability", rank: 2)], player: true),
                       Attributes(table: "Data/stats.table", pools: [ResourcePool(name: "mana", maxStat: "maxMana")]))

let result = world.cast("Spells/FrostBolt.ability", by: mage, target: mob)   // or aim: point for ground abilities
if let failure = result.failure { showError(failure.message) }               // .onCooldown, .outOfRange, .notEnoughResource…
if let bar = world.castState(of: mage) { castBar.fill = bar.progress }      // cast bars, channel bars (1 - progress)
world.cooldownRemaining("Spells/FrostBolt.ability", of: mage)
world.globalCooldownRemaining(of: mage)
world.interruptCast(of: mob, by: mage, lockout: 4)
world.cancelCast(of: mage)                                                   // escape
world.applyAura("Spells/Chill.aura", from: mage, to: mob)                    // or "<ability path>#<aura id>"
for aura in world.auras(on: mob) { print(aura.name, aura.remaining, aura.stacks) }
for line in world.abilities.entries(after: lastSeen) { print(world.combatLogText(line)) }
```

`world.cast` checks, in order: the caster is alive and knows the ability at that rank (its
`Caster.abilities`; an empty list or no `Caster` knows everything), the rank's level, crowd
control, an active cast, the school's lockout, the GCD category, cooldown or charges, the cost,
the target (exists, alive, enemy or friend as the targeting says, in range) and the requirements.
On failure nothing changes. Then:

- The GCD starts at once. A cast-time ability shows a cast bar (`ActiveCast`: elapsed, duration,
  `progress`) and pays its cost and starts its cooldown when it finishes, after checking again
  that it can pay and the target is alive and in range (plus `rangeLeeway`, 2 m). Instants and
  channels pay and start their cooldown when they start.
- Each hit on the caster (a `combat` hit with damage) pushes the cast back `pushback` seconds
  (twice at most); a channel loses that much instead.
- Moving more than `movementTolerance` (2 cm) in a frame cancels a cast unless it can be cast while
  moving.
- An interrupt (an `interrupt` effect or `interruptCast`) stops an interruptible cast and locks its
  school for the lockout; stuns, fears and silences stop casts too.
- With a `projectile` the effects land when it reaches the target (it follows a moving target).

Units without a `Caster` cast with rank 1 and any ability; units without `Health` can't be targeted.
Hostility: `Health.team` (an empty team is everyone's enemy), a pet is never hostile to its owner
or the owner's other pets (`world.isHostile`). Units face +Z in their own space
(`abilities.forward`, used by behind-target checks, cones, lines and knockbacks without a direction).

### Pets and summons

A `summon` effect with `pet` settings spawns a unit owned by the caster (`Pet`: `owner`,
`settings` {mode assist / passive / stay, followDistance, attackRange, speed, attackAbility,
attackDamage, attackInterval, attackSchool}, `remaining`). In assist mode it follows its owner and
attacks the owner's target (`world.abilityTarget(of:)`: the unit the owner last cast a hostile
unit ability at, or `setAbilityTarget`), with `attackAbility` when it has one (cast like any other)
or a plain attack of `attackDamage` every `attackInterval` seconds. A taunt makes it attack the
taunter. It walks straight there (no pathfinding) unless it has a `BehaviorTreeRunner`: then the
"abilities" system points the runner's `target` at what it should attack (else its owner) and
the tree's `chase` / `attack` / `moveTo` nodes (with navmesh) drive it. It disappears when its time
runs out or its owner dies or is gone (`unsummon` in the log). `world.pets(of:)`, `world.petTarget(_:)`.

### Combat log

Every cast start and end (success, failed, interrupted, cancelled), channel tick, projectile,
effect (damage, periodic damage, heal, periodic heal, resource, miss with a reason, knockback,
teleport, interrupt, dispel, taunt, summon, triggered ability), aura change (applied, refreshed,
removed, expired, dispelled, immune), cooldown, unsummon and death is a `CombatLogEntry`
(`world.abilities.log`, 1024 kept, numbered: `entries(after:)`): kind, time, source, target,
ability and aura (keys and names), amount, overkill / overhealing, school, stacks, duration, cast
id, reason, killed. `world.combatLogText(_:)` writes it as a line: "Mage's Frost Bolt hits Mob for
30 frost.", "Mob gains Chilled.".

### Networking

Execution is server-authoritative. `NetAbilityServer` (on a `NetServerMessages`) handles
`CastRequest {request, ability, rank, target, aim}` from a client's player entity
(`messages.players`) by casting with `world.cast`, and replies `CastReply` (accepted with the cast
id, cast time and GCD, or refused with the `CastFailure`). After each world update its `update()`
turns new log lines into events: `CastBarEvent` (start / success / failed / interrupted with the
lockout / cancelled) and `AuraEvent` (applied / refreshed / removed, with stacks, durations, crowd
control) to everyone, `CooldownEvent` to the caster's client, and every log line batched in one
`CombatLogEvent`. An aura's stat modifiers reach clients with the replicated `Attributes`, health
with `Health`.

`NetAbilityClient` makes the client world a mirror (`abilities.isAuthority = false`: timers count
down, nothing is applied). `cast(_:target:aim:)` checks the cast against the mirror (refusing at
once what the server would refuse, without a round trip), then **predicts**: the GCD and the cast
bar start in the same frame as the press, and the request goes out. An accepted reply keeps the
prediction; a refused one rolls the GCD and cast bar back. The server's cast bar, interrupt,
lockout, cooldown, aura and log events update the mirror; a predicted cast the player cancels by
moving is cancelled on the server too.

`AbilityNetTests` runs a server and a client in process with 150 ms latency each way (300 ms round
trip): the GCD and cast bar start on the client at the press (0 ms); the server starts the cast
183 ms later and the reply arrives after 366 ms; Frost Bolt lands 2.2 s after the press (1.5 s
cast, 0.5 s flight) with 30 frost damage and Chilled, which the client sees with its slowed
`moveSpeed`; a Counterspell from the mob stops the next cast on the client 199 ms after the
server interrupted it, frost is locked out (the client refuses a new Frost Bolt locally), and a
cast the server refuses (mana drained a moment before) is rolled back 333 ms after the press.

### Tools, tab and Visual Script

`ability.new` (from `ability.examples`: Frost Bolt, Corruption, Arcane Missiles, Blizzard, Cone of
Cold, Counterspell, Hammer of Justice, Renew, Cleanse, Eviscerate, Shadowstep, Summon Water
Elemental, Taunt), `ability.get`, `ability.set`, `ability.edit` (fields, effects, auras and
requirements by index or id, ranks), `ability.open`, `ability.preview` (simulates casting at a target
dummy: the combat log as a timeline, damage, healing, DPS, auras, resources spent), and `aura.new`,
`aura.get`, `aura.set`, `aura.edit`, `aura.open` for `.aura` files. While playing: `ability.cast`,
`ability.state` (cast bar, cooldowns, charges, GCDs, lockouts, auras, crowd control, diminishing
returns, movement multiplier, pets) and `ability.log`. See [Builders.md](Builders.md#ability-builder)
for the tab and [MCPTools.md](MCPTools.md).

Visual Script nodes: Cast Ability, Cancel Cast, Interrupt Cast, Apply Aura, Remove Aura, Get Cast
Bar, Get Cooldown, Has Aura, Get Crowd Control, and the events On Cast Start, On Cast End, On Aura
Applied, On Aura Removed, On Combat Log.

## Items, inventory and equipment (ACRO_NEEDS 10)

Item definitions live in a data table; each character's items are an `Inventory` component
(backpack, equipped bags, equipment) of item instances. Every change goes through the World API,
which checks it, commits it to an inventory store and only then writes the component, the
equipment's stat modifiers and what others see, so a request is all or nothing. A server runs the
same API for typed client requests. Sources: `EngineScene/Gameplay/Items/` (`ItemDefinition.swift`,
`Inventory.swift`, `InventoryOperations.swift` the rules, `InventoryWorld.swift` the API,
`InventoryStore.swift`), `EngineAssets/Assets/ItemTable.swift`, `EngineNet/Net/InventoryNet.swift`,
tools in `EditorCore/EditorInventoryCommands.swift`. Tests: `InventoryTests`, `InventoryNetTests`,
`InventoryToolsTests`.

### Item tables

A `.table` with a number column `stackSize` and a column `slot` is an item table; each row is an
item named by its id. `item.newTable` writes a starter one (weapons, armor, a class-restricted
robe, a unique ring, two bags, a potion, trade goods). Every column but `stackSize` and `slot` is
optional:

| Column | Type | Meaning |
|---|---|---|
| `name`, `description` | text | Shown to players (the id when empty) |
| `icon` | asset | An image |
| `quality` | enum | poor, common, uncommon, rare, epic, legendary, artifact |
| `stackSize` | number | How many fit in a slot (1: doesn't stack) |
| `slot` | enum | none, head, neck, shoulders, back, chest, shirt, tabard, wrists, hands, waist, legs, feet, finger (finger1/2), trinket (trinket1/2), oneHand (either hand), mainHand, offHand, twoHand (main hand, empties the off hand), ranged, bag |
| `stats` | text | Modifiers while equipped: `strength +10, critChance +5%, armor x1.1, moveSpeed =7` (add, percent, multiply, override) |
| `useAbility` | asset | An `.ability` cast when used (potions, scrolls) |
| `consumeOnUse` | bool (true) | Using it takes one |
| `bind` | enum | none, pickup (when it enters an inventory), equip (first equipped), use (first used): soulbound to `Inventory.owner` |
| `unique` | bool | Only one may be owned |
| `durability` | number | The most durability (0: doesn't wear); at 0 the item's stats stop applying |
| `sellPrice` | number | For vendors (item 11) |
| `level` | number | The `level` stat needed to equip or use it |
| `classes` | text | `warrior, paladin`: classes that may equip or use it (`Inventory.characterClass`) |
| `requires` | text | A stat formula condition: `strength >= 20` |
| `bagSlots` | number | A bag's slots |
| `visual`, `bone` | asset, text | A `.meshbuild` attached to the bone when equipped (default bone by slot: head, chest, hand.R, hand.L, hips, foot.L) |

Warnings (at import, in the Data Table tab, in `table.*` and `inventory.get`): unknown slots,
binds and qualities, stats that don't parse, a use ability, icon or visual that doesn't exist (or
isn't an `.ability` / `.meshbuild`), stacking equipment, unique items that stack, bags without
`bagSlots`, stats or visuals on items that can't be equipped, a `requires` that doesn't parse.
Code can register definitions without a table: `world.items.register(ItemDefinition(...))`.

### Instances and inventories

An `ItemInstance` is `id` (unique on the server: a split makes a new id, a merge retires one, a
moved, dropped or looted item keeps its id), `item` (the row id), `count`, `durability`,
`boundTo` and `properties` (free-form per-instance data: a random suffix, enchants, a crafter).

`Inventory`: `owner` (the store key and who bound items belong to), `table`, `backpackSize` (16),
`bagSlotCount` (4), `characterClass`, `containers` (`[0]` the backpack, `[k]` the bag equipped in
`bag<k>`, sized by its `bagSlots`), `equipment` (slot name → instance) and `revision`. A location
(`ItemLocation`) is a container slot (`"0:3"`) or an equipment slot (`"mainHand"`).

```swift
let hero = world.spawn(Transform(), Attributes(table: "Data/stats.table"),
                       Inventory(owner: "character-42", table: "Data/Items.table", characterClass: "warrior"))
world.grantItems([ItemGrant("copperSword"), ItemGrant("linenCloth", count: 30)], to: hero)  // loot, rewards: all or nothing
world.equipItem(from: .bag(0, 0), in: hero)                 // stats as "item:<id>" modifiers on Attributes
world.moveItem(from: .bag(0, 1), to: .bag(0, 5), count: 10, in: hero)   // a split
world.moveItem(from: .bag(0, 5), to: .bag(0, 1), in: hero)               // a merge (or a swap)
world.equipItem(from: .bag(0, 2), in: hero)                 // a bag into bag1 adds container 1
world.unequipItem("mainHand", in: hero)
world.sortInventory(of: hero)                               // merge stacks, best quality first
world.useItem(at: .bag(0, 3), target: ally, by: hero)       // casts useAbility, takes one
world.dropItem(at: .bag(0, 1), count: 5, from: hero)        // a Loot entity on the ground
world.lootItem(from: corpse, index: 0, by: hero)            // dead (Health), in range, allowed
world.addLoot([ItemGrant("wolfPelt", count: 2)], to: corpse)  // loot tables (item 11) call this
world.damageEquipment(5, of: hero); world.repairItems(of: hero)
let result = world.destroyItem(at: .bag(0, 4), count: 1, in: hero)
if let failure = result.failure { print(failure, result.message) }   // .inventoryFull, .staleItem…
```

Rules: moving onto the same item merges up to the stack size (the rest stays); onto a different
item swaps whole stacks; part of a stack into an empty slot splits. An equipment slot as a
destination equips (slot kind, `level`, `classes` and `requires` checked; bind on equip); a
two-hand weapon sends the off-hand item to the bags (refused if they're full). A bag can't leave
its bag slot while it holds items, or go inside itself. Unique items are refused when one is owned;
soulbound items can't be dropped (destroy them). Every operation takes an optional `expect`: the
instance id the requester saw at the source, refused as `staleItem` if another is there now.

Equipped items give their `stats` as modifiers with source `item:<instance id>` and the item's
name as label (broken ones give none), so `attributes.get` breakdowns show them.
`EquipmentVisuals` (replicated to everyone) lists each equipped item, its visual and bone; the
"items" system (`world.addGameplay`) attaches visuals with `world.items.attachVisual`, which
`useItemTables` sets to spawn the `.meshbuild` under the bone entity of that name
(`attachEquipmentVisual`). It is a basic hook: item 31 will replace it with equipment that hides or
covers body regions. The system also applies inventories changed outside the API (a scene file,
the inspector).

### Persistence

`world.items.store` is an `InventoryStore`: `load(owner:)`, `commit([InventoryCommit])` (all or
none, each with the revision it was read at: a store that moved on refuses, as a second server
process would cause) and `allocateInstanceIDs`. Each operation is one commit; if the store refuses
or fails, the operation is refused (`storeFailed`) and nothing changes in the world.
`MemoryInventoryStore` keeps them in memory (`failNextCommits` simulates an outage);
`SaveGameInventoryStore(saves:slot:)` rewrites a `SaveGames` slot atomically after each commit.
`world.loadInventory(for:)` replaces an entity's inventory with its owner's stored one (and applies
its stats); `world.storeInventory(of:)` writes a new character's kit. The database (ACRO_NEEDS 14)
implements the same protocol with one SQL transaction per commit; a trade or mail (several
inventories in one commit) fits the same `commit([...])`.

### Networking

Server-authoritative, nothing predicted. `NetInventoryServer` (on a `NetServerMessages`) handles
`InventoryRequest {request, op, from, to, slot, count, expect, target, index}` from a client's
player entity: `op` is move, split, equip, unequip, destroy, use, sort, drop or loot. A request
number at or below the client's last one is refused as `duplicateRequest`; locations, counts and
`expect` are checked by the item rules; then it runs the World API and replies `InventoryReply`
(accepted or the `ItemFailure`, the revision, items removed). After each change, and in
`update()`, the owner alone gets an `InventoryUpdate`: the changed slots, or the whole inventory
when the layout changed (a bag equipped) or on joining. Inventories are owner-only
(`ReplicationAudience.owner`), but per-client snapshot filtering (ACRO_NEEDS 2) doesn't exist yet,
so don't list `Inventory` in `Replicated.components`: the typed updates already reach only the
owner. List `EquipmentVisuals` there so others see what a character wears.

`NetInventoryClient` sends requests (`move`, `split`, `equip`, `unequip`, `destroy`, `use`, `sort`,
`drop`, `loot`), filling `expect` from its mirror, and writes the mirror (`inventory`) to its
`player` entity's `Inventory`; the update for a request arrives before its reply.

`InventoryNetTests` runs a server and a client in process at 150 ms each way: the player loots a
dead mob (refused while it lives), equips a sword (+10 strength on the server, others see it in
`EquipmentVisuals`), swaps it for a mace, can't drop the now-soulbound sword, drops cloth, and a
replayed request number is refused; a loot round trip takes 300-400 ms. Then a fuzz: 10,000
requests over 150 ms latency with 20 ms jitter, 5% loss and 5% duplication, up to 24 in flight:
random moves, splits, merges, equips, unequips, drops, loots of ground items, destroys, uses and
sorts at occupied, empty, out-of-range and invented locations, about 300 replayed request numbers
and 200 garbage requests, while the server grants loot about 260 times. Every item is accounted
for (per item, what is in the inventory and on the ground equals what was granted minus what was
destroyed or used), instance ids stay unique, stacks stay within their size, equipment fits its
slots, bag containers match their bags, and the equipment's modifiers, the store and the client's
mirror all equal the server's inventory. A run: 1,686 accepted, 8,020 refused, 294 duplicates,
1,942 updates (3 full), 201 s simulated in 12 s.

### Tools

`item.newTable` (a starter item table), `inventory.get` (items, equipment, counts, the equipment's
modifiers, visuals, log, warnings), `inventory.give` (grants; `table` adds an Inventory),
`inventory.move` (move, split, merge, swap, equip by moving to a slot; `sort: true`),
`inventory.equip` (equip, or `unequip: slot`) and `inventory.remove` (destroy, drop or use). In
edit mode each change is one undo step on the Inventory; while playing it changes the live world.
See [MCPTools.md](MCPTools.md).
