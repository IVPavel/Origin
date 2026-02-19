//
//  CardCollectionExampleView.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 26.12.2025.
//

import SwiftUI

struct CardCollectionExampleView: View {
    
    let sections: [CardCollectionSection] = CardCollectionSection.makeSections()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 30) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Title")
                        .font(.system(size: 40, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)
                    
                    Text("Subtitle")
                        .font(.title3)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                .padding(.top, 20)
                
                BigCard(item: CardCollectionItem(
                    icon: "square.stack.3d.up.fill",
                    color: .blue)
                )
                .padding(.horizontal)
                
                Divider()
                    .padding(.horizontal)
                
                ForEach(sections) { section in
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(section.title)
                                    .font(.title2)
                                    .bold()
                                Text(section.subtitle)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Button("button") {}
                                .font(.subheadline)
                        }
                        .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(section.items) { item in
                                    SmallCard(item: item)
                                }
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 20)
                        }
                    }
                }
            }
            .padding(.bottom, 50)
        }
    }
}

#Preview {
    CardCollectionExampleView()
}
