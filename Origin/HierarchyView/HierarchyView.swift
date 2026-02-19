//
//  HierarchyView.swift
//  Origin
//
//  Created by Pavlo Ivanov on 11.12.2025.
//


import SwiftUI

struct HierarchyView: View {
    
    let nodes: [UIViewNode]
    @State var previewNode: UIViewNode?
    private let didTapClose: () -> Void
    
    init(nodes: [UIViewNode], didTapClose: @escaping () -> Void) {
        self.nodes = nodes
        self.didTapClose = didTapClose
    }
    
    var body: some View {
        NavigationStack {
            List(nodes, children: \.listOfChildren) { node in
                NavigationLink(value: node) {
                    VStack(spacing: 4) {
                        HStack(spacing: 4) {
                            Image(systemName: node.iconName)
                            Text(node.formattedName)
                                .font(.system(size: 12))
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        rectDescription("frame: \(node.view.frame.debugDescription)")
                        rectDescription("bounds: \(node.view.frame.debugDescription)")
                        rectDescription("zPosition: \(node.view.layer.zPosition)")
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: didTapClose) {
                        Image(systemName: "xmark")
                    }
                }
            }
            .navigationDestination(for: UIViewNode.self) { node in
                Hierarchy3DView(uiView: node.view)
            }
        }
    }
    private func rectDescription(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 10))
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private extension UIViewNode {
    @MainActor
    var listOfChildren: [UIViewNode]? { children.isEmpty ? nil : children }
    var iconName: String {
        switch view {
        case is UILabel:
            return "l.square"
        default:
            return "inset.filled.square"
        }
    }
}
