//
//  SquaresFrameLayoutExampleUIView.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 02.12.2025.
//

import UIKit

final class SquaresFrameLayoutExampleUIView: UIView {
    
    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Private methods
    private func setupUI() {
        self.backgroundColor = .systemGray6
        
        let titleLabel = UILabel(frame: CGRect(x: 10, y: 10, width: 200, height: 40))
        titleLabel.text = "Title label"
        titleLabel.textColor = .white
        titleLabel.font = .boldSystemFont(ofSize: 20)
        titleLabel.backgroundColor = .darkGray
        self.addSubview(titleLabel)
        
        let container1 = createView(color: .systemRed, frame: CGRect(x: 40, y: 150, width: 300, height: 300))
        self.addSubview(container1)
        addLabel(to: container1, text: "Lvl 1")
        
        let level2 = createView(color: .systemOrange, frame: CGRect(x: 100, y: 100, width: 180, height: 180))
        container1.addSubview(level2)
        addLabel(to: level2, text: "Lvl 2")
        
        let level3 = createView(color: .systemYellow, frame: CGRect(x: 20, y: 20, width: 140, height: 140))
        level2.addSubview(level3)
        addLabel(to: level3, text: "Lvl 3")
        
        let level4 = createView(color: .systemGreen, frame: CGRect(x: 35, y: 35, width: 70, height: 70))
        level3.addSubview(level4)
        addLabel(to: level4, text: "Lvl 4")
        
        let level5 = createView(color: .systemBlue, frame: CGRect(x: -20, y: -20, width: 40, height: 40))
        level4.addSubview(level5)
        
        let level6 = createView(color: .systemPurple, frame: CGRect(x: 10, y: 10, width: 20, height: 20))
        level5.addSubview(level6)
        
        let container2 = createView(color: .systemTeal, frame: CGRect(x: 50, y: 500, width: 100, height: 100))
        self.addSubview(container2)
        addLabel(to: container2, text: "Lvl 1")
        
        let container3 = createView(color: .brown, frame: CGRect(x: 250, y: 500, width: 50, height: 50))
        self.addSubview(container3)
        addLabel(to: container3, text: "Lvl 1")
        
        let container3Child = createView(color: .magenta, frame: CGRect(x: 10, y: 10, width: 30, height: 30))
        container3.addSubview(container3Child)
    }
    
    private func createView(color: UIColor, frame: CGRect) -> UIView {
        let view = UIView(frame: frame)
        view.backgroundColor = color
        view.layer.borderColor = UIColor.white.cgColor
        view.layer.borderWidth = 1
        return view
    }
    
    private func addLabel(to view: UIView, text: String) {
        let label = UILabel(frame: CGRect(x: 2, y: 2, width: view.bounds.width - 2, height: 15))
        label.text = text
        label.font = .systemFont(ofSize: 10)
        label.textColor = .black
        view.addSubview(label)
    }
}
