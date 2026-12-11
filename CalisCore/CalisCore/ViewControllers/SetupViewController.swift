//
//  SetupViewController.swift
//  CalisCore
//
//  Created by  Alexander Fedoseev on 15.09.2026.
//

import UIKit

/// Контроллер экрана настройки тренировки.
/// Позволяет выбрать длительность и количество упражнений.
final class SetupViewController: UIViewController {

    // MARK: - Dependencies

    private let viewModel: SetupViewModelProtocol

    // MARK: - UI Elements

    private let nextButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("consent.button".localized, for: .normal)
        button.tintColor = .white
        button.backgroundColor = .systemOrange
        button.layer.cornerRadius = 12
        return button
    }()

    private let versionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = UIColor(named: AppConstants.Colors.labelText)
        label.numberOfLines = 1
        label.textAlignment = .center
        let version = Bundle.main.appVersion
        let build = Bundle.main.appBuild
        label.text = "version".localized + " \(version) (\(build))"
        return label
    }()

    // MARK: - Init

    init() {
        self.viewModel = SetupViewModel()
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        nextButton.addTarget(self, action: #selector(nextButtonTapped), for: .touchUpInside)
        bindViewModel()
    }

    // MARK: - Binding

    private func bindViewModel() {
        
        
        viewModel.onNext = { [weak self] in
            let viewController = ViewController()
            self?.navigationController?.pushViewController(viewController, animated: true)
        }
    }

    // MARK: - Setup UI

    private func setupUI() {
        view.backgroundColor = .white
        view.addSubview(nextButton)
        view.addSubview(versionLabel)
        setupConstraints()
    }
    
    // MARK: - Actions

    @objc
    private func nextButtonTapped() {
        viewModel.next()
    }
}

// MARK: - Layout

private extension SetupViewController {
    func setupConstraints() {
        [
            nextButton,
            versionLabel
        ].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }

        NSLayoutConstraint.activate([
            
            nextButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: AppConstants.Layout.paddingLargeButton),
            nextButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -AppConstants.Layout.paddingLargeButton),
            nextButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -AppConstants.Layout.paddingLargeButtonBottom),
            nextButton.heightAnchor.constraint(equalToConstant: AppConstants.Layout.buttonHeightStandard),
            
            versionLabel.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -2),
            versionLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
}
