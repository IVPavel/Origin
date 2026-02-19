//
//  Hierarchy3DViewController.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 02.12.2025.
//

import UIKit
import SwiftUI
import RealityKit

final class Hierarchy3DViewController: UIViewController {
    private struct HierarchyLevelComponent: Component {
        var level: Int
    }
    // MARK: - Properties
    var updateDepth: ((Float) -> Void)?
    var rootView: UIView?
    
    private let activityIndicator = UIActivityIndicatorView()
    private let arView = ARView()
    
    private let rootEntity = AnchorEntity()
    private let cameraAnchor = AnchorEntity(world: .zero)
    
    private var lastPanX: CGFloat = .zero
    
    // MARK: - Methods
    override func loadView() {
        view = arView
        updateDepth = { [weak self] depth in
            guard let self else { return }
            rootEntity.children.forEach { entity in
                guard let level = entity.components[HierarchyLevelComponent.self]?.level else { return }
                let depthScaleCoefficient: Float = 30
                let newZ = level.float * max(depth / depthScaleCoefficient, Constant.minDepth)
                entity.position.z = max(newZ, Constant.minDepth)
            }
        }
        
        setupARView()
        setupActivityIndicator()
        setupGestures()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard let rootView else { return }
        hierarchy(rootView, rootView: rootView, level: .zero)
        activityIndicator.stopAnimating()
    }
    
    override func viewWillLayoutSubviews() {
        activityIndicator.center = view.center
    }
    
    // MARK: - Private methods
    private func setupARView() {
        arView.cameraMode = .nonAR
        arView.scene.anchors.append(rootEntity)
        arView.environment.background = .color(.clear)
        
        let camera = PerspectiveCamera()
        camera.camera.fieldOfViewInDegrees = Constant.Camera.fieldOfViewInDegrees
        camera.look(at: .zero, from: SIMD3<Float>(0, 0, Constant.Camera.z), relativeTo: nil)
        
        cameraAnchor.addChild(camera)
        arView.scene.addAnchor(cameraAnchor)
    }
    
    private func setupActivityIndicator() {
        view.addSubview(activityIndicator)
        activityIndicator.startAnimating()
    }
    
    private func hierarchy(_ view: UIView, rootView: UIView, level: Int) {
        let depth = max(level.float * Constant.minDepth, Constant.minDepth)
        if let model = viewToEntity(view, rootView: rootView, depth: depth) {
            model.components.set(HierarchyLevelComponent(level: level))
            rootEntity.children.append(model)
        }
        view.subviews.enumerated().forEach {
            hierarchy($0.element, rootView: rootView, level: level + 1 + $0.offset)
        }
    }
    
    private func viewToEntity(_ view: UIView, rootView: UIView, depth: Float) -> Entity? {
        guard let cgImage = view
            .toImageWithoutSubviews
            .resizedTo8192pxIfNeeded
            .cgImage
        else { return nil }
        
        let rect = view.convert(view.bounds, to: rootView)
        
        let coefficient = Constant.onePointPerMillimeter * Constant.Camera.scaleCoefficient * (Constant.Camera.z - depth)
        let width = Float(rect.width) * coefficient
        let height = Float(rect.height) * coefficient
        
        let px = Float(rect.midX - rootView.frame.midX)
        let py = Float(rect.midY - rootView.frame.midY)

        let position = SIMD3<Float>(
            x: px * coefficient,
            y: -py * coefficient,
            z: depth
        )

        let options = TextureResource.CreateOptions(semantic: .color, mipmapsMode: .none)
        let texture: TextureResource
        do {
            texture = try TextureResource(image: cgImage, options: options)
        } catch let error {
            fatalError("\(#file), \(#function), \(#line): \(error)")
        }
        
        var material = UnlitMaterial()
        material.faceCulling = .none
        material.blending = .transparent(opacity: 1.0)
        material.opacityThreshold = .zero
        material.color = .init(texture: .init(texture))
        
        let mesh = MeshResource.generatePlane(width: width, height: height)
        let model = ModelEntity(mesh: mesh, materials: [material])
        model.position = position
        
        let border = makeBorderEntity(
            size: CGSize(width: width, height: height),
            borderWidth: 1.0 * coefficient,
            color: .systemGray
        )
        border.position.z = Constant.minDepth
        model.addChild(border)
        
        return model
    }
    
    private func makeBorderEntity(size: CGSize, borderWidth: Float, color: UIColor) -> Entity {
        let borderContainerEntity = Entity()
        
        var material = UnlitMaterial()
        material.color = .init(tint: color)
        
        let horizontalMesh = MeshResource.generateBox(size: [size.width.float + borderWidth, borderWidth, borderWidth])
        let verticalMesh = MeshResource.generateBox(size: [borderWidth, size.height.float, borderWidth])
        
        let y: Float = size.height.float / 2
        let x: Float = size.width.float / 2
        
        let top = ModelEntity(mesh: horizontalMesh, materials: [material])
        top.position.y = y
        
        let bottom = ModelEntity(mesh: horizontalMesh, materials: [material])
        bottom.position.y = -y
    
        let left = ModelEntity(mesh: verticalMesh, materials: [material])
        left.position.x = -x
        
        let right = ModelEntity(mesh: verticalMesh, materials: [material])
        right.position.x = x
        
        borderContainerEntity.addChild(top)
        borderContainerEntity.addChild(bottom)
        borderContainerEntity.addChild(left)
        borderContainerEntity.addChild(right)
        
        return borderContainerEntity
    }
}

extension Hierarchy3DViewController {
    private func setupGestures() {
        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(panAction))
        arView.addGestureRecognizer(panGesture)
        
        let pinchZoom = UIPinchGestureRecognizer(target: self, action: #selector(pinchAction))
        arView.addGestureRecognizer(pinchZoom)
    }
    @objc private func pinchAction(_ gesture: UIPinchGestureRecognizer) {
        guard gesture.state == .changed else { return }
        
        let currentScale = rootEntity.scale.x
        var newScale = currentScale * Float(gesture.scale)
        if newScale < Constant.minScale {
            newScale = Constant.minScale
        }
        if newScale > Constant.maxScale {
            newScale = Constant.maxScale
        }
        
        let scaleFactor = newScale / currentScale
        rootEntity.scale *= scaleFactor
        
        gesture.scale = 1.0
    }
    @objc private func panAction(_ gesture: UIPanGestureRecognizer) {
        let translation = gesture.translation(in: arView)
        switch gesture.state {
        case .changed:
            let angle = Float(translation.x - lastPanX) * 0.01
            let rotationChange = simd_quatf(angle: angle, axis: [0, 1, 0])
            
            rootEntity.transform.rotation = rootEntity.transform.rotation * rotationChange
            lastPanX = translation.x
        case .ended, .cancelled:
            lastPanX = .zero
        default:
            break
        }
    }
}
