//
//  HierarchyView.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 01.12.2025.
//

import SwiftUI

struct Hierarchy3DView: View {
    
    @State private var depth: Float = 0
    
    let uiView: UIView
    
    init(uiView: UIView) {
        self.uiView = uiView
    }
    
    var body: some View {
        ZStack {
            Hierarchy3DViewControllerRepresentable(depth: $depth, uiView: uiView)
                .ignoresSafeArea()
            VStack {
                Spacer()
                Slider(value: $depth)
                    .padding(.horizontal)
            }
        }
    }
}

#Preview {
    Hierarchy3DView(uiView: UIView())
}
