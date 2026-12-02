//
//  Phase.swift
//  CalisCore
//
//  Created by  Alexander Fedoseev on 20.10.2026.
//

import Foundation

/// Описание фаз упражнения.
/// - `begin` / `end` = `nil` — переходной анимации нет.
/// - `{character}` в `SceneModel.name` — плейсхолдер, подставляется
///   `Character.rawValue` в `resolved(for:)`.
/// - Камера хранится в `SceneModel` каждой фазы — у каждого упражнения своя.
struct Phase {
    let begin: SceneModel?
    let work: SceneModel
    let end: SceneModel?
    let isReversed: Bool

    init(begin: SceneModel?,
         work: SceneModel,
         end: SceneModel?,
         isReversed: Bool = false) {
        self.begin = begin
        self.work = work
        self.end = end
        self.isReversed = isReversed
    }

    func resolved(for character: Character) -> Phase {
        func resolve(_ scene: SceneModel?) -> SceneModel? {
            guard let scene = scene else { return nil }
            return SceneModel(
                name: scene.name.replacingOccurrences(of: "{character}", with: character.rawValue),
                radiusOrbitMul: scene.radiusOrbitMul,
                azimuth: scene.azimuth,
                elevation: scene.elevation,
                scaledCenterMulX: scene.scaledCenterMulX,
                scaledCenterMulY: scene.scaledCenterMulY,
                scaledCenterMulZ: scene.scaledCenterMulZ
            )
        }

        return Phase(
            begin: resolve(begin),
            work: resolve(work)!,
            end: resolve(end),
            isReversed: isReversed
        )
    }
}
