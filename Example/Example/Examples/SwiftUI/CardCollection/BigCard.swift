//
//  BigCard.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 26.12.2025.
//

import SwiftUI

struct BigCard: View {
    
    let item: CardCollectionItem
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [item.color.opacity(0.8), item.color],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: item.icon)
                    .font(.system(size: 40))
                    .foregroundColor(.white.opacity(0.9))
                    .padding(.bottom, 10)

                Text(item.title)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .lineLimit(2)
                
                Text(item.subtitle)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .padding(6)
                    .background(.ultraThinMaterial)
                    .cornerRadius(8)
                    .foregroundColor(.white)
            }
            .padding(24)
        }
        .frame(height: 350)
        .cornerRadius(20)
        .shadow(color: item.color.opacity(0.3), radius: 10, x: 0, y: 10)
    }
}

#Preview {
    BigCard(item: CardCollectionItem(icon: "square.stack.3d.up.fill", color: .blue))
}
