//
//  ItemsAutoLayoutExampleUIView.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 16.12.2025.
//

import UIKit

final class ItemsAutoLayoutExampleUIView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        self.backgroundColor = .systemGray6
        
        let vStack = UIStackView()
        vStack.axis = .vertical
        vStack.spacing = 40
        vStack.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(vStack)
        
        NSLayoutConstraint.activate([
            vStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            vStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12),
            vStack.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 12),
        ])
        
        vStack.addArrangedSubview(makeHeaderView())
        vStack.addArrangedSubview(makeStackView())
        vStack.addArrangedSubview(makeDescriptionLabel())
    }
    
    private func makeHeaderView() -> UIView {
        let headerView = UIView()
        headerView.backgroundColor = .systemIndigo
        headerView.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(headerView)
        
        let titleLabel = UILabel()
        titleLabel.text = "Header view"
        titleLabel.font = .boldSystemFont(ofSize: 30)
        titleLabel.textColor = .white
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        headerView.addSubview(titleLabel)
        
        NSLayoutConstraint.activate([
            headerView.heightAnchor.constraint(equalToConstant: 60),
            
            titleLabel.centerXAnchor.constraint(equalTo: headerView.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: headerView.centerYAnchor),
            titleLabel.topAnchor.constraint(equalTo: headerView.topAnchor, constant: 10),
            titleLabel.bottomAnchor.constraint(equalTo: headerView.bottomAnchor, constant: -10),
            titleLabel.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 10),
            titleLabel.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -10),
        ])
        return headerView
    }
    
    private func makeStackView() -> UIView {
        let colorsStackView = makeColorsStackView()
        let containerView = makeContainerWithCircle()
        
        let hStack = UIStackView()
        hStack.axis = .horizontal
        hStack.translatesAutoresizingMaskIntoConstraints = false
        hStack.spacing = 10
        hStack.addArrangedSubview(colorsStackView)
        hStack.addArrangedSubview(containerView)
        
        self.addSubview(hStack)
        
        NSLayoutConstraint.activate([
            hStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            hStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12),
            hStack.heightAnchor.constraint(equalToConstant: 200)
        ])
        return hStack
    }
    
    private func makeDescriptionLabel() -> UIView {
        let label = UILabel()
        label.text = "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum."
        label.numberOfLines = .zero
        label.textAlignment = .center
        label.backgroundColor = .systemTeal.withAlphaComponent(0.3)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }
    
    private func makeContainerWithCircle() -> UIView {
        let containerView = UIView()
        containerView.backgroundColor = .white
        containerView.layer.borderColor = UIColor.black.cgColor
        containerView.layer.borderWidth = 2
        containerView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(containerView)
        
        let circleView = UIView()
        circleView.backgroundColor = .systemGreen
        circleView.layer.cornerRadius = 25
        circleView.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(circleView)
        
        NSLayoutConstraint.activate([
            circleView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            circleView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            circleView.widthAnchor.constraint(equalToConstant: 50),
            circleView.heightAnchor.constraint(equalToConstant: 50),
        ])
        
        return containerView
    }
    
    private func makeColorsStackView() -> UIView {
        let vStack = UIStackView()
        vStack.axis = .vertical
        vStack.spacing = 10
        vStack.distribution = .fillEqually
        vStack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(vStack)
        vStack.widthAnchor.constraint(equalToConstant: 100).isActive = true
        
        let colors: [UIColor] = [.systemRed, .systemOrange, .systemYellow]
        colors.enumerated().forEach { index, color in
            let container = UIView()
            container.backgroundColor = color
            container.layer.cornerRadius = 8
            
            let label = UILabel()
            label.text = "Stack item \(index)"
            label.textAlignment = .center
            label.font = .boldSystemFont(ofSize: 12)
            label.textColor = .white
            label.translatesAutoresizingMaskIntoConstraints = false
            container.addSubview(label)
            
            NSLayoutConstraint.activate([
                label.centerXAnchor.constraint(equalTo: container.centerXAnchor),
                label.centerYAnchor.constraint(equalTo: container.centerYAnchor),
                label.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 4),
                label.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -4),
                label.topAnchor.constraint(equalTo: container.topAnchor, constant: 4),
                label.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -4),
            ])
            
            vStack.addArrangedSubview(container)
        }
        
        return vStack
    }
}
