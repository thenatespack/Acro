# Gameplay systems

Gameplay building blocks that live in `EngineScene/Gameplay` (components and world API) and
`Engine/Gameplay` (the play-mode systems `world.addGameplay` installs). Damage, hitboxes and
interaction are described in [Tools.md](../Tools.md) ("Combat and interaction"); this page covers
stats.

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
