//
//  Workout.swift
//  CalisCore
//
//  Created by  Alexander Fedoseev on 20.10.2026.
//

import Foundation

/*enum Workout: String {
    case pushup
    case plank
    case jumping_jacks
    case burpee
    case situps
    case bicycle_situp
    case pistol
    case pike // idle_to_plank plank_to_idle
    case jump_pushup // idle_to_plank plank_to_idle
    case cross_jumps_rotation // cross_jumps_rotation cross_jumps_rotation
    case circle_crunch // idle_to_situps situps_to_idle
    case squat // nil nil
    case squat_bent_arms // nil nil
             
}
*/

/// Тип упражнения. Только идентификатор — никаких ассетов и камер.
/// Имена USDZ и параметры камеры — в `DataSource.phase(for:)`.
enum Workout: String, CaseIterable {
    case pushup
    case plank
    case jumping_jacks
    case burpee
    case situps
    case bicycle_situp
    case pistol
    case pike
    case jump_pushup
    case cross_jumps_rotation
    case cross_jumps
    case circle_crunch
    case squat
    case squat_bent_arms
}
