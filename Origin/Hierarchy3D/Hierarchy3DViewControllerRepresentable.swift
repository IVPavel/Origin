//
//  Hierarchy3DViewControllerRepresentable.swift
//  Origin
//
//  Created by Pavlo Ivanov on 11.12.2025.
//

import SwiftUI

struct Hierarchy3DViewControllerRepresentable: UIViewControllerRepresentable {
    typealias VC = Hierarchy3DViewController
    
    @Binding var depth: Float
    let uiView: UIView
    
    func makeUIViewController(context: Context) -> VC {
        let vc = VC()
        vc.rootView = uiView
        return vc
    }
    func updateUIViewController(_ uiViewController: VC, context: Context) {
        uiViewController.updateDepth?(depth)
    }
}
