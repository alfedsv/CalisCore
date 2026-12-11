//
//  SetupViewModel.swift
//  CalisCore
//
//  Created by  Alexander Fedoseev on 15.09.2026.
//

import Foundation

protocol SetupViewModelProtocol: AnyObject {

    var onNext: (() -> Void)? { get set }

    func next()
}

final class SetupViewModel: SetupViewModelProtocol {
    
    var onNext: (() -> Void)?
    
    func next() {
        onNext?()
    }
}
