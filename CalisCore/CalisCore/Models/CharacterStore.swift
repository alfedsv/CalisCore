//
//  CharacterStore.swift
//  CalisCore
//
//  Created by  Alexander Fedoseev on 20.10.2026.
//

import Foundation

/// Хранилище выбранного персонажа.
/// - Единая точка записи/чтения `UserDefaults`.
/// - При отсутствии сохранённого значения возвращает `.michelle`.
final class CharacterStore {

    static let shared = CharacterStore()

    private let key = "selectedCharacter"
    private let defaults = UserDefaults.standard

    private init() {}

    /// Выбранный персонаж. Если ничего не сохранено — `.michelle`.
    var selected: Character {
        get {
            guard let raw = defaults.string(forKey: key), let character = Character(rawValue: raw) else {
                return .michelle
            }
            return character
        }
        set {
            defaults.set(newValue.rawValue, forKey: key)
        }
    }
}
