import Testing
import Foundation
@testable import Engine

@Suite struct CharacterAppearanceTests {
    @Test func probeTiming() {
        for p: Float in [1, 1.1] {
            let t0 = Date()
            let rig = CharacterRig(template: .humanoid, proportions: CharacterProportions(head: p))
            let parts = rig.bodyParts()
            let tris = parts.reduce(0) { $0 + $1.geometry.indices.count / 3 }
            let verts = parts.reduce(0) { $0 + $1.geometry.vertices.count }
            print("PROBE realistic head \(p): \(Date().timeIntervalSince(t0) * 1000) ms, \(tris) tris \(verts) verts, parts \(parts.map(\.name))")
        }
        let t1 = Date()
        let toy = CharacterRig(template: .humanoid, style: .toy).bodyParts()
        print("PROBE toy: \(Date().timeIntervalSince(t1) * 1000) ms \(toy.reduce(0) { $0 + $1.geometry.indices.count / 3 }) tris")
    }
}
