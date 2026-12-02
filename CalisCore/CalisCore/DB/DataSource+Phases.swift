//
//  DataSource+Phases.swift
//  CalisCore
//
//  Created by  Alexander Fedoseev on 20.10.2026.
//

import Foundation

extension DataSource {

    /// Фазы упражнения с плейсхолдером `{character}` в именах ассетов.
    /// Вызывающий код обычно использует `phaseResolved(for:)`.
    static func phase(for workout: Workout) -> Phase {
        switch workout {

        case .pushup:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )

        case .plank:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )

        case .jumping_jacks:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )

        case .burpee:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )

        case .situps:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )

        case .bicycle_situp:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )

        case .pistol:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )

        case .pike:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )

        case .jump_pushup:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )

        case .cross_jumps_rotation:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )

        case .cross_jumps:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )

        case .circle_crunch:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )

        case .squat:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )

        case .squat_bent_arms:
            return Phase(
                begin: scene("{character}_pushup_b", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7),
                work:  scene("{character}_pushup",   elevation: .pi / 4, centerY: -0.3, radiusOrbitMul: 2.7),
                end:   scene("{character}_pushup_e", elevation: .pi / 4, centerY: -0.15, radiusOrbitMul: 2.7)
            )
        }
    }

    /// Фазы с подставленным `{character}`.
    static func phaseResolved(for workout: Workout, character: Character) -> Phase {
        phase(for: workout).resolved(for: character)
    }

    // MARK: - Scene helper

    private static func scene(_ name: String, elevation: Float, centerY: Float, radiusOrbitMul: Float) -> SceneModel {
        SceneModel(
            name: name,
            radiusOrbitMul: radiusOrbitMul,
            azimuth: .pi / 8,
            elevation: elevation,
            scaledCenterMulX: 0,
            scaledCenterMulY: centerY,
            scaledCenterMulZ: 0
        )
    }
}
