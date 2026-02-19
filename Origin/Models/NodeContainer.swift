//
//  NodeContainer.swift
//  Origin
//
//  Created by Pavlo Ivanov on 11.12.2025.
//

import UIKit

struct NodeContainer {
    let node: UIViewNode
}

struct UIViewNode: Identifiable, Hashable {
    var id: ObjectIdentifier { ObjectIdentifier(view) }
    @MainActor
    var children: [UIViewNode] { view.subviews.map { $0.asNode } }
    let view: UIView
    let image: UIImage
    
    @MainActor
    init(view: UIView) {
        self.view = view
        self.image = view.toImage
    }
    
    var formattedName: String {
        "\(type(of: view))"
    }
}

extension UIView {
    var asNode: UIViewNode { UIViewNode(view: self) }
}
