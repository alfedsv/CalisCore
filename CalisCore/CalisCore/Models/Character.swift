//
//  Character.swift
//  CalisCore
//
//  Created by  Alexander Fedoseev on 20.10.2026.
//

import Foundation


enum Character: String, CaseIterable {
    case lola
    case sofie
    case adam
    case jennifer
    case bryce
    case david
    case michelle
}

extension Character {
    var displayName: String {
        switch self {
        case .lola: return "Lola"
        case .sofie: return "Sofie"
        case .adam: return "Adam"
        case .jennifer: return "Jennifer"
        case .bryce: return "Bryce"
        case .david: return "David"
        case .michelle: return "Michelle"
        }
    }

    /// ID для USDZ-файлов. Совпадает с префиксами в `DataSource`:
    var assetPrefix: String {
        switch self {
        case .lola: return "lola"
        case .sofie: return "sofie"
        case .adam: return "adam"
        case .jennifer: return "jennifer"
        case .bryce: return "bryce"
        case .david: return "david"
        case .michelle: return "michelle"
        }
    }
    
    /// Сцена танца для карусели.
    var danceScene: SceneModel {
        switch self {
        case .lola:     return DataSource.rumbaDancingLola
        case .sofie:    return DataSource.rumbaDancingSofie
        case .adam:     return DataSource.rumbaDancingAdam
        case .jennifer: return DataSource.rumbaDancingJennifer
        case .bryce:    return DataSource.rumbaDancingBryce
        case .david:    return DataSource.rumbaDancingDavid
        case .michelle: return DataSource.rumbaDancingMichelle
        }
    }
    
    /// Сцена покоя.
    var idleScene: SceneModel {
            switch self {
            case .lola:     return DataSource.idleLola
            case .sofie:    return DataSource.idleSofie
            case .adam:     return DataSource.idleAdam
            case .jennifer: return DataSource.idleJennifer
            case .bryce:    return DataSource.idleBryce
            case .david:    return DataSource.idleDavid
            case .michelle: return DataSource.idleMichelle
            }
        }
}
