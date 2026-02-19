//
//  AnyUIViewContentRepresentable.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 16.12.2025.
//

import SwiftUI

struct AnyUIViewContentRepresentable: UIViewControllerRepresentable {
    
    let view: () -> UIView
    
    func makeUIViewController(context: Context) -> UIViewController {
        let vc = UIViewController()
        vc.view = view()
        return vc
    }
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}
