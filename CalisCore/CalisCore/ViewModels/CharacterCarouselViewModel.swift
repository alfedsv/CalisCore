//
//  CharacterCarouselViewModel.swift
//  CalisCore
//
//  Created by  Alexander Fedoseev on 17.10.2026.
//


import Foundation

protocol CharacterCarouselViewModelProtocol: AnyObject {
    var characters: [Character] { get }
    var selectedIndex: Int { get }
    var onSelectedIndexChanged: ((Int) -> Void)? { get set }
    var onNext: ((Character) -> Void)? { get set }

    func selectCharacter(at index: Int)
    func next()
}

final class CharacterCarouselViewModel: CharacterCarouselViewModelProtocol {

    let characters: [Character] = Character.allCases
    private(set) var selectedIndex: Int = 0

    var onSelectedIndexChanged: ((Int) -> Void)?
    var onNext: ((Character) -> Void)?

    init() {
        // По умолчанию — персонаж из UserDefaults (или .michelle).
        let saved = CharacterStore.shared.selected
        if let idx = characters.firstIndex(of: saved) {
            selectedIndex = idx
        }
    }

    func selectCharacter(at index: Int) {
        guard index >= 0, index < characters.count else { return }
        guard index != selectedIndex else { return }
        selectedIndex = index
        onSelectedIndexChanged?(index)
    }

    func next() {
        onNext?(characters[selectedIndex])
    }
}
/*protocol CharacterCarouselViewModelProtocol: AnyObject {
    var characters: [CharacterModel] { get }
    var selectedIndex: Int { get }
    var onSelectedIndexChanged: ((Int) -> Void)? { get set }
    var onNext: ((CharacterModel) -> Void)? { get set }

    func selectCharacter(at index: Int)
    func next()
}

final class CharacterCarouselViewModel: CharacterCarouselViewModelProtocol {

    let characters: [CharacterModel]
    private(set) var selectedIndex: Int = 0

    var onSelectedIndexChanged: ((Int) -> Void)?
    var onNext: ((CharacterModel) -> Void)?

    init() {
        self.characters = [
            CharacterModel(id: "lola", name: "Lola",  idleScene: DataSource.idleLola, danceScene: DataSource.rumbaDancingLola),
            CharacterModel(id: "adam", name: "Adam",   idleScene: DataSource.idleAdam, danceScene: DataSource.rumbaDancingAdam),
            CharacterModel(id: "sofie", name: "Sofie", idleScene: DataSource.idleSofie, danceScene: DataSource.rumbaDancingSofie),
            CharacterModel(id: "jennifer", name: "Jennifer",  idleScene: DataSource.idleJennifer, danceScene: DataSource.rumbaDancingJennifer),
            CharacterModel(id: "bryce", name: "Bryce",   idleScene: DataSource.idleBryce, danceScene: DataSource.rumbaDancingBryce),
            CharacterModel(id: "david", name: "David", idleScene: DataSource.idleDavid, danceScene: DataSource.rumbaDancingDavid),
            CharacterModel(id: "michelle", name: "Michelle", idleScene: DataSource.idleMichelle, danceScene: DataSource.rumbaDancingMichelle),
        ]
    }

    func selectCharacter(at index: Int) {
        guard index >= 0, index < characters.count else { return }
        guard index != selectedIndex else { return }
        selectedIndex = index
        onSelectedIndexChanged?(index)
    }

    func next() {
        onNext?(characters[selectedIndex])
    }
}*/
