//
//  DebugHierarchyService.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 10.12.2025.
//

import SwiftUI

public final class DebugHierarchyService {
    
    private var debugWindow: UIWindow?
    @MainActor
    public static let shared = DebugHierarchyService()
    
    private init() {}
    
    @MainActor
    public func start() {
        guard let windowScene = UIApplication.activeWindowScene else { return }
        
        let view = HierarchyView(
            nodes: UIApplication.windows.map(\.asNode),
            didTapClose: { [weak self] in
                self?.openCloseWindow(needsOpen: false)
            })
        let vc = UIHostingController(rootView: view)
        
        let window = UIWindow(windowScene: windowScene)
        window.windowLevel = .alert
        window.rootViewController = vc
        window.isHidden = false
        window.alpha = .zero
        debugWindow = window
        
        openCloseWindow(needsOpen: true)
    }
    @MainActor
    private func openCloseWindow(needsOpen: Bool) {
        UIView.animate(withDuration: 0.4) { [weak self] in
            self?.debugWindow?.alpha = needsOpen ? 1 : 0
        } completion: { isFinished in
            if !needsOpen {
                self.debugWindow = nil
            }
        }
    }
}
