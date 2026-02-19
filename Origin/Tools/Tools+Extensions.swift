//
//  Tools+Extensions.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 10.12.2025.
//

import UIKit

extension UIApplication {
    public static var windows: [UIWindow] {
        shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
    }
    static var activeWindowScene: UIWindowScene? {
        UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first { $0.activationState == .foregroundActive }
    }
}

extension UIView {
    @MainActor
    var toImage: UIImage {
        UIGraphicsImageRenderer(bounds: self.bounds).image { ctx in
            self.layer.render(in: ctx.cgContext)
        }
    }
    var toImageWithoutSubviews: UIImage {
        let viewsForHide = subviews.filter { $0.isHidden == false }
        viewsForHide.forEach { $0.isHidden = true }
        let imageFromView = self.toImage
        viewsForHide.forEach { $0.isHidden = false }
        return imageFromView
    }
}

extension CGSize {
    init(width: Float, height: Float) {
        self.init(width: CGFloat(width), height: CGFloat(height))
    }
}

extension UIImage {
    var resizedTo8192pxIfNeeded: UIImage {
        let px8192: CGFloat = 8192
        let scaledHeight = self.size.height * self.scale
        let scaledWidth = self.size.width * self.scale
        guard scaledHeight > px8192 || scaledWidth > px8192 else {
            return self
        }
        let scaleFactor = min(px8192 / scaledWidth, px8192 / scaledHeight)
        let newSize = CGSize(
            width: self.size.width * scaleFactor,
            height: self.size.height * scaleFactor
        )
        return UIGraphicsImageRenderer(size: newSize).image { _ in
            self.draw(in: CGRect(origin: .zero, size: newSize))
        }
    }
}

extension CGFloat {
    var float: Float { Float(self) }
}

extension Int {
    var float: Float { Float(self) }
}
