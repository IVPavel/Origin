//
//  CardCollectionModels.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 26.12.2025.
//

import SwiftUI

struct CardCollectionSection: Identifiable {
    let id = UUID()
    let title: String = "Section title"
    let subtitle: String = "Section subtitle"
    let items: [CardCollectionItem]
}

extension CardCollectionSection {
    static func makeSections() -> [CardCollectionSection] {
        return [
            CardCollectionSection(items: [
                CardCollectionItem(icon: "list.bullet.rectangle.portrait.fill", color: .orange),
                CardCollectionItem(icon: "text.alignleft", color: .purple),
                CardCollectionItem(icon: "photo.on.rectangle.angled", color: .pink)
            ]),
            CardCollectionSection(items: [
                CardCollectionItem(icon: "arrow.triangle.2.circlepath", color: .green),
                CardCollectionItem(icon: "eye.fill", color: .indigo),
                CardCollectionItem(icon: "globe", color: .teal)
            ]),
            CardCollectionSection(items: [
                CardCollectionItem(icon: "bolt.fill", color: .yellow),
                CardCollectionItem(icon: "arrow.up.left.and.arrow.down.right", color: .red)
            ])
        ]
    }
}

struct CardCollectionItem: Identifiable {
    let id = UUID()
    let title: String = "Title"
    let subtitle: String = "Subtitle"
    let icon: String
    let color: Color
}
