//
//  SmallCard.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 26.12.2025.
//

import SwiftUI

struct SmallCard: View {
    
    let item: CardCollectionItem
    
    var body: some View {
        VStack(alignment: .leading) {
            ZStack {
                Rectangle()
                    .fill(item.color.opacity(0.1))
                
                Image(systemName: item.icon)
                    .font(.system(size: 30))
                    .foregroundColor(item.color)
            }
            .frame(height: 120)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.headline)
                    .foregroundColor(.primary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                
                Text(item.subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(12)
            Spacer()
        }
        .frame(width: 160, height: 200)
        .background(Color(uiColor: .secondarySystemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 5)
    }
}

#Preview {
    SmallCard(item: CardCollectionItem(icon: "square.stack.3d.up.fill", color: .blue))
}

