//
//  FloatingWindowManager.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 26.12.2025.
//

import SwiftUI

final class FloatingWindowManager {
    
    private var window: UIWindow?
    static let shared = FloatingWindowManager()
    
    private init() {}
    
    func show() {
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              window == nil
        else {
            return
        }
        
        let window = UIWindow(windowScene: scene)
        let windowSize = CGSize(width: 40, height: 40)
        let offset: CGFloat = 24
        let x: CGFloat = window.frame.width - windowSize.width - offset
        let y: CGFloat = window.frame.height - window.safeAreaInsets.bottom - offset - windowSize.height
        window.frame = CGRect(origin: CGPoint(x: x, y: y), size: windowSize)
        
        window.windowLevel = .alert
        window.backgroundColor = .clear
        
        let controller = UIHostingController(rootView: FloatingButtonView())
        controller.view.backgroundColor = .clear
        
        window.rootViewController = controller
        window.isHidden = false
        self.window = window
    }
}
