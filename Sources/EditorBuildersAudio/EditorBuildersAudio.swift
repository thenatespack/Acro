import EditorCore
import Engine
import Foundation

/// The builder tabs of this module: the Music Builder (see EditorCore/EditorBuilders.swift).
@MainActor
package enum EditorBuildersAudio {
    package static var modules: [EditorBuilderModule] { [music] }

    static let musicAsset = EditorBuilderAsset(isFile: { $0.isMusicBuildFile($1) }, newTitle: "New Music", newCommand: MusicNewCommand.id,
                                               create: { $0.run(MusicNewCommand.self, .init(folder: $1))?.asset },
                                               open: { $0.run(MusicOpenCommand.self, .init(asset: AssetReference($1))) })

    static var music: EditorBuilderModule {
        EditorBuilderModule(panelID: EditorLayout.musicBuilder, title: "Music Builder",
                            commands: EditorMusicBuildCommands.all + EditorMusicSampleCommands.all, asset: musicAsset,
                            inspector: { context in
            let session = context.session, id = context.asset
            guard session.isMusicBuildFile(id) else { return nil }
            let open = Button("Open in Music Builder", role: .primary, name: "openMusicBuilder") { [unowned session] in
                session.run(MusicOpenCommand.self, .init(asset: AssetReference(id)))
            }
            open.command = MusicOpenCommand.id.rawValue
            open.tooltip = "Edit this song in the Music Builder tab (or double-click it in the Assets panel)"
            let build = session.assets?.musicBuild(of: id)
            let summary = build.map { b in
                "A synthesized song in \(b.musicKey.name) at \(Int(b.tempo)) BPM, \(b.playOrder.count) parts, \(Int(b.duration)) s. "
            } ?? ""
            return [HStack(spacing: 6, [open, Spacer()]),
                    context.note(summary + "Play it in the game with AssetDatabase.play (it loops on the music bus) or an AudioEmitter's clip.")]
        }) { app in
            let workspace = MusicBuilderWorkspace(session: app.session)
            return EditorBuilderTab(workspace: workspace, view: workspace.view, update: { [unowned workspace] _, _ in workspace.update() },
                                    connect: { [unowned app, unowned workspace] in
                app.session.onOpenMusicBuild = { [unowned app] id in
                    guard workspace.open(id) else { return }
                    app.showBuilderPanel(EditorLayout.musicBuilder)
                }
            })
        }
    }
}

extension EditorApp {
    /// The Music Builder tab (MusicBuilderWorkspace.swift).
    public var musicWorkspace: MusicBuilderWorkspace! { builderWorkspace(MusicBuilderWorkspace.self) }
}

extension AssetBrowserModel {
    /// Creates a generated song in the current folder (`music.new`) and selects it.
    @discardableResult
    public func newMusic() -> AssetID? { newBuilderAsset(EditorBuildersAudio.musicAsset) }
}
