import Foundation
import Testing
@testable import EditorCore
@testable import EditorBuildersMesh
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets
@testable import EngineMeshBuild
@testable import EngineUI

// The shape options (loft spines, sweep up/twist, extrude holes/bevel, lathe angle/wall) through
// the tools, and the guard that files without them build byte-identically.

/// FNV-1a over every vertex's position, normal and UV bits and every index.
private func digest(_ g: MeshGeometry?) -> UInt64 {
    var h: UInt64 = 0xcbf2_9ce4_8422_2325
    func mix(_ x: UInt32) { h = (h ^ UInt64(x)) &* 0x100_0000_01b3 }
    guard let g else { mix(0xdead); return h }
    for v in g.vertices {
        for f in [v.position.x, v.position.y, v.position.z, v.normal.x, v.normal.y, v.normal.z, v.uv.x, v.uv.y] { mix(f.bitPattern) }
    }
    for i in g.indices { mix(i) }
    return h
}

/// Parts with the curve and profile shapes as old files wrote them.
private let oldShapeFixtures: [MeshBuildPart] = {
    var parts: [MeshBuildPart] = []
    parts.append(MeshBuildPart(name: "S1", shape: .sweep, path: [Vec3(0, 0, 0), Vec3(0, 0.5, 0), Vec3(0.4, 0.8, 0.1)], radius: 0.04))
    parts.append(MeshBuildPart(name: "S2", shape: .sweep, path: [Vec3(0, 0, 0), Vec3(0, 1, 0), Vec3(0, 2, 0.3)], radius: 0.05,
                               radii: [1, 0.6, 0]))
    parts.append(MeshBuildPart(name: "S3", shape: .sweep, path: [Vec3(0.5, 0, 0), Vec3(0, 0, 0.5), Vec3(-0.5, 0, 0), Vec3(0, 0, -0.5)],
                               radius: 0.03, closed: true))
    parts.append(MeshBuildPart(name: "S4", shape: .sweep, profile: [Vec2(-0.05, -0.02), Vec2(0.05, -0.02), Vec2(0.05, 0.02), Vec2(-0.05, 0.02)],
                               path: [Vec3(0, 0, 0), Vec3(1, 0, 0), Vec3(1, 0, 1)], straight: true))
    parts.append(MeshBuildPart(name: "S5", shape: .sweep, path: [Vec3(0, 0, 0), Vec3(0.1, 0.5, 0), Vec3(0.3, 1, 0.2), Vec3(0.2, 1.4, 0.5)]))
    var ribbon = MeshBuildPart(name: "R", shape: .sweep, path: [Vec3(0, 0, 0), Vec3(0, 0.4, 0.1), Vec3(0.1, 0.7, 0.3)])
    ribbon.ribbon = 0.06
    parts.append(ribbon)
    parts.append(MeshBuildPart(name: "L1", shape: .loft, sections: [
        MeshBuildSection(at: 0, size: Vec2(0.3, 0.2), roundness: 2), MeshBuildSection(at: 0.3, size: Vec2(0.32, 0.22), roundness: 2),
        MeshBuildSection(at: 0.4, size: Vec2(0.08, 0.08)), MeshBuildSection(at: 0.5, size: Vec2(0.08, 0.08))]))
    parts.append(MeshBuildPart(name: "L2", shape: .loft, sections: [
        MeshBuildSection(center: Vec3(0, 0.5, -2), size: Vec2(0, 0)), MeshBuildSection(at: -1, size: Vec2(1.4, 1), roundness: 1.5),
        MeshBuildSection(at: 2, size: Vec2(1.2, 0.9), roundness: 3)], axis: .z))
    parts.append(MeshBuildPart(name: "L3", shape: .loft, straight: true, sections: [
        MeshBuildSection(at: 0, profile: [Vec2(0, 0), Vec2(1, 0), Vec2(0.5, 1)]),
        MeshBuildSection(at: 1, size: Vec2(0.5, 0.5), profile: [Vec2(0, 0), Vec2(1, 0), Vec2(0.5, 1)])], axis: .x))
    parts.append(MeshBuildPart(name: "La", shape: .lathe, segments: 32,
                               profile: [Vec2(0, 0), Vec2(0.2, 0), Vec2(0.26, 0.3), Vec2(0.12, 0.6), Vec2(0.16, 0.7)]))
    parts.append(MeshBuildPart(name: "La2", shape: .lathe, size: Vec3(2, 1, 2), profile: [Vec2(0.1, 0), Vec2(0.3, 0.5), Vec2(0.1, 1)]))
    parts.append(MeshBuildPart(name: "E1", shape: .extrude, size: Vec3(1, 1, 0.1),
                               profile: [Vec2(0, 0), Vec2(0.6, 0), Vec2(0.6, 0.2), Vec2(0.2, 0.2), Vec2(0.2, 1), Vec2(0, 1)]))
    parts.append(MeshBuildPart(name: "E2", shape: .extrude, size: Vec3(1, 1, 0.3),
                               profile: [Vec2(0, 0), Vec2(0, 1), Vec2(1, 1), Vec2(1, 0)]))
    parts.append(MeshBuildPart(name: "B1", shape: .box, size: Vec3(1, 0.5, 0.3), bevel: 0.05))
    parts.append(MeshBuildPart(name: "B2", shape: .cylinder, size: Vec3(0.5, 0.2, 0.5), bevel: 0.03))
    parts.append(MeshBuildPart(name: "T", shape: .tube, size: Vec3(0.5, 0.4, 0.5)))
    return parts
}()

@MainActor
@Suite struct MeshBuildShapeOptionsToolsTests {
    /// Files without the new keys build exactly as before (the digest was taken before the change).
    @Test func oldShapesBuildByteIdentically() {
        var h: UInt64 = 0xcbf2_9ce4_8422_2325
        for part in oldShapeFixtures { h = (h ^ digest(part.geometry())) &* 0x100_0000_01b3 }
        for example in MeshBuildExamples.all {
            for part in example.build.expanded().parts where part.shape != .sculpt && part.shape != .foliage {
                h = (h ^ digest(part.geometry())) &* 0x100_0000_01b3
            }
        }
        print("MeshBuildShapeOptionsToolsTests digest: \(String(h, radix: 16))")
        #expect(String(h, radix: 16) == "20dba3fe89257cd4")
    }
}
