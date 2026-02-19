//
//  Constant.swift
//  Origin
//
//  Created by Pavlo Ivanov on 18.12.2025.
//

import Foundation

struct Constant {
    static let onePointPerMillimeter: Float = 0.001
    static let minDepth: Float = 0.00001
    static let minScale: Float = 0.1
    static let maxScale: Float = 5.0
    
    struct Camera {
        static let z: Float = 1
        static let fieldOfViewInDegrees: Float = 60
        
        static var scaleCoefficient: Float {
            let fovRadians = Camera.fieldOfViewInDegrees * (.pi / 180.0)
            return Float(2.0 * tan(fovRadians / 2.0))
        }
    }
}
