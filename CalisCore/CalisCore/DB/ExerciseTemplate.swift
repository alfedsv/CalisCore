//
//  ExerciseTemplate.swift
//  CalisCore
//
//  Created by  Alexander Fedoseev on 20.10.2026.
//

import Foundation

/// Описание упражнения **без привязки к персонажу**.
///
/// Шаблон хранит только смысловую часть:
/// - идентификатор (`"pushup"`) — используется для построения имён USDZ
///   (`"\(character)_pushup"`, `"\(character)_pushup_b"`, ...);
/// - ключи локализации для названия и описания.
///
/// Сами 3D-сцены для конкретного персонажа подставляет `DataSource.scenes(for:exerciseID:)`.
struct ExerciseTemplate {
    /// Идентификатор упражнения. Совпадает с суффиксом в именах USDZ:
    /// `"pushup"` → `"lola_pushup"`, `"michelle_pushup_b"` и т.д.
    let id: String

    /// Ключ локализации названия (`workout.name.<id>`).
    let nameKey: String

    /// Ключ локализации описания (`workout.description.<id>`).
    let descriptionKey: String
}
