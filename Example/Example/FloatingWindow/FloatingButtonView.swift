//
//  FloatingButtonView.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 26.12.2025.
//

import Origin
import SwiftUI

struct FloatingButtonView: View {
    var body: some View {
        Button(
            action: {
                Origin.DebugHierarchyService.shared.start()
            },
            label: {
                ZStack {
                    Circle()
                        .fill(Color.blue)
                        .frame(width: 40, height: 40)
                    
                    Image(systemName: "square.stack.3d.down.right")
                        .foregroundColor(.white)
                        .font(.system(size: 20, weight: .bold))
                }
            }
        )
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.clear)
        .ignoresSafeArea()
    }
}
