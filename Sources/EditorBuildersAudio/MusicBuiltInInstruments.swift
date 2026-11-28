import EditorCore
import Engine
import Foundation

// The built-in sampled instruments: a small CC0 starter pack (grand piano, organ, strings,
// pizzicato, solo violin, horn, flute, clarinet, harp, glockenspiel, marimba, timpani, upright
// bass, drum kit) from the Versilian Community Sample Library and VSCO 2 Community Edition,
// shipped in this module's resources (Instruments/<Id>/instrument.json and Ogg Vorbis files;
// credits in Instruments/LICENSE.md). Using one copies its samples into the project
// (Assets/Instruments/<Name>/), so a project stays self-contained and packs as usual.

/// One built-in instrument.
public struct MusicBuiltInInstrument: Codable, Equatable, Sendable {
    /// The folder name ("GrandPiano").
    public var id: String
    /// "Grand Piano".
    public var name: String
    /// The library: "VCSL" or "VSCO 2 CE".
    public var source: String
    /// keys, strings, brass, woodwind, plucked, mallets, percussion, bass or drums.
    public var kind: String
    /// The synth preset (or drum kit) a track using it is set to; it plays if a sample is missing.
    public var instrument: String
    /// Where the recordings came from (repository folders at a fixed commit).
    public var sources: [String]
    /// The instrument, with sample paths relative to its folder.
    public var samples: MusicSampler

    /// "Grand Piano (VCSL)".
    public var title: String { "\(name) (\(source))" }
    public var isDrums: Bool { samples.drums != nil }
    /// Where `use` copies the samples: "Instruments/Grand Piano".
    public var assetFolder: String { "Instruments/" + name }

    private enum CodingKeys: String, CodingKey { case name, source, kind, instrument, sources, samples }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = ""
        name = try c.decode(String.self, forKey: .name)
        source = try c.decode(String.self, forKey: .source)
        kind = try c.decode(String.self, forKey: .kind)
        instrument = try c.decode(String.self, forKey: .instrument)
        sources = try c.decodeIfPresent([String].self, forKey: .sources) ?? []
        samples = try c.decode(MusicSampler.self, forKey: .samples)
    }

    /// The sampler with its paths under `Assets/` (in `assetFolder`) and its title as the preset name.
    public var projectSampler: MusicSampler {
        var s = samples
        let folder = assetFolder
        s.zones = s.zones?.map { z in var z = z; z.sample = folder + "/" + z.sample; return z }
        s.drums = s.drums?.mapValues { z in var z = z; z.sample = folder + "/" + z.sample; return z }
        s.soundFont = nil
        s.preset = title
        return s
    }
}

/// The built-in instruments and where their files are.
public enum MusicBuiltInInstruments {
    /// The folder holding one folder per instrument (in this module's resource bundle).
    public static var directory: URL? {
        if let path = ProcessInfo.processInfo.environment["ACRO_INSTRUMENTS"], !path.isEmpty { return URL(fileURLWithPath: path) }
        return Bundle.module.url(forResource: "Instruments", withExtension: nil)
    }

    nonisolated(unsafe) private static var cache: [MusicBuiltInInstrument]?
    private static let lock = NSLock()

    /// Every built-in instrument, in a fixed order (keys, strings, winds, plucked, mallets, percussion, bass, drums).
    public static var all: [MusicBuiltInInstrument] {
        lock.withLock {
            if let cache { return cache }
            var list: [MusicBuiltInInstrument] = []
            if let dir = directory, let names = try? FileManager.default.contentsOfDirectory(atPath: dir.path) {
                for name in names.sorted() {
                    let url = dir.appendingPathComponent(name).appendingPathComponent("instrument.json")
                    guard let data = try? Data(contentsOf: url), var inst = try? JSONDecoder().decode(MusicBuiltInInstrument.self, from: data) else { continue }
                    inst.id = name
                    list.append(inst)
                }
            }
            let order = ["keys", "strings", "brass", "woodwind", "plucked", "mallets", "percussion", "bass", "drums"]
            list.sort { (order.firstIndex(of: $0.kind) ?? 99, $0.name) < (order.firstIndex(of: $1.kind) ?? 99, $1.name) }
            cache = list
            return list
        }
    }

    /// An instrument by id ("GrandPiano"), name ("Grand Piano") or title ("Grand Piano (VCSL)"), ignoring case and spaces.
    public static func named(_ text: String) -> MusicBuiltInInstrument? {
        func key(_ s: String) -> String { s.lowercased().filter { $0.isLetter || $0.isNumber } }
        let wanted = key(text)
        return all.first { key($0.id) == wanted || key($0.name) == wanted || key($0.title) == wanted }
    }

    /// The sample files of `instrument` (on disk, in the resource bundle).
    public static func files(of instrument: MusicBuiltInInstrument) -> [URL] {
        guard let dir = directory?.appendingPathComponent(instrument.id) else { return [] }
        return instrument.samples.samplePaths.map { dir.appendingPathComponent($0) }
    }

    /// The built-in that suits a generated track of `genre` (nil: keep the synth). Drum tracks
    /// with the acoustic kit get the drum kit; electronic and chip voices stay synthesized.
    public static func pick(for track: MusicTrack, genre: MusicGenre) -> MusicBuiltInInstrument? {
        let id: String?
        if track.isDrums {
            id = track.instrument == "drums" ? "DrumKit" : nil
        } else {
            let role = track.pattern.kind
            switch (genre, track.instrument) {
            case (.chiptune, _): id = nil
            case (.electronic, "pluck"): id = "Marimba"
            case (.electronic, _): id = nil
            case (.orchestral, "strings") where role == "melody": id = "SoloViolin"
            case (.battle, "lead"): id = "FrenchHorn"
            case (.battle, "pluck"), (.rock, "pluck"): id = "PizzicatoStrings"
            case (.orchestral, "bass"), (.ambient, "bass"), (.dungeon, "bass"): id = "Strings"
            case (.orchestral, "subBass"), (.ambient, "subBass"), (.dungeon, "subBass"): id = "Strings"
            case (_, "bass"), (_, "subBass"): id = "UprightBass"
            case (.dungeon, "softLead"): id = "Clarinet"
            case (_, "softLead"): id = "Flute"
            case (_, "strings"), (_, "pad"): id = "Strings"
            case (_, "keys"): id = "GrandPiano"
            case (_, "organ"): id = "ChurchOrgan"
            case (_, "bell"): id = "Glockenspiel"
            case (_, "pluck"): id = "Harp"
            default: id = nil
            }
        }
        return id.flatMap { id in all.first { $0.id == id } }
    }
}

extension EditorSession {
    /// Copies `instrument`'s samples into the project (Assets/Instruments/<Name>/, files that are
    /// already there and the same are left alone) and returns the sampler playing them and the
    /// files written.
    public func installBuiltInInstrument(_ instrument: MusicBuiltInInstrument) throws -> (sampler: MusicSampler, files: [String]) {
        guard let assets else { throw CommandError.failed("no project is open") }
        guard let dir = MusicBuiltInInstruments.directory?.appendingPathComponent(instrument.id) else {
            throw CommandError.failed("the built-in instruments aren't installed with this editor")
        }
        let fm = FileManager.default
        var written: [String] = []
        for file in instrument.samples.samplePaths {
            let path = instrument.assetFolder + "/" + file
            let dest = assets.project.url(forAssetPath: path)
            guard let data = try? Data(contentsOf: dir.appendingPathComponent(file)) else {
                throw CommandError.failed("built-in instrument \(instrument.name): \(file) is missing")
            }
            if (try? Data(contentsOf: dest)) != data {
                try fm.createDirectory(at: dest.deletingLastPathComponent(), withIntermediateDirectories: true)
                try data.write(to: dest, options: .atomic)
                written.append(path)
            }
        }
        if !written.isEmpty { assets.refresh() }
        return (instrument.projectSampler, written)
    }

    /// Plays `instrument` on `track` of the song `song` (one undo step; the track is added if
    /// missing). Returns the files written and the song's warnings.
    @discardableResult
    public func useBuiltInInstrument(_ instrument: MusicBuiltInInstrument, into song: AssetID, track: String) throws -> (files: [String], warnings: [String]) {
        guard let assets, var build = assets.musicBuild(of: song) else {
            throw CommandError.failed("\(assets?.path(of: song) ?? song.description) isn't a readable .music file")
        }
        if let existing = build.track(named: track), existing.isDrums != instrument.isDrums {
            throw CommandError.failed("\(instrument.title) is a \(instrument.isDrums ? "drum kit" : "pitched instrument"), and track \"\(track)\" "
                                      + (existing.isDrums ? "is a drum track" : "isn't a drum track"))
        }
        let (sampler, files) = try installBuiltInInstrument(instrument)
        if let index = build.tracks.firstIndex(where: { $0.name == track }) {
            build.tracks[index].samples = sampler
        } else {
            build.tracks.append(MusicTrack(name: track, instrument: instrument.instrument,
                                           pattern: MusicPattern(kind: instrument.isDrums ? "drums" : "chords", style: instrument.isDrums ? "rock" : "block"),
                                           samples: sampler))
        }
        let warnings = applyMusicBuild(build, to: song, label: "Use \(instrument.name)") ?? []
        return (files, warnings)
    }

    /// Gives each track of `build` the built-in instrument that suits it (`MusicBuiltInInstruments.pick`),
    /// copying the samples into the project. Returns the names of the instruments used.
    @discardableResult
    func applyBuiltInInstruments(to build: inout MusicBuild, genre: MusicGenre) throws -> [String] {
        var used: [String] = []
        for i in build.tracks.indices {
            guard let instrument = MusicBuiltInInstruments.pick(for: build.tracks[i], genre: genre) else { continue }
            build.tracks[i].samples = try installBuiltInInstrument(instrument).sampler
            used.append("\(build.tracks[i].name): \(instrument.title)")
        }
        return used
    }
}
