# Origin
A lightweight, **RealityKit**-powered Swift package that brings Xcode's "Debug View Hierarchy" directly to your device. It allows you to visualize and inspect UIKit and SwiftUI views through an interactive 3D inspector.

## Preview
<img width="1970" alt="Image" src="https://github.com/user-attachments/assets/82526420-7242-4718-95f8-4b570f5b36be" />

## Features
- 🗃️ **View Hierarchy Inspector**: Browse through your view hierarchy in a navigable list.
- 🧊 **3D Visualization**: Explore view layers in 3D space.
- 🔍 **Detail Inspector**: View frames, bounds, and layer properties at a glance.

## Requirements
- **iOS**: 18.0+
- **Swift**: 6.2+
- **Xcode**: 16.0+

## Installation
### Swift Package Manager 
Add the following to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/Origin/Origin.git", branch: "main")
]
```

Or add through Xcode: `File` > `Add Package Dependencies` > Enter URL:

`https://github.com/Origin/Origin.git`

## Usage
To launch the inspector, bind the start method to a button action or any event trigger:
```swift
import Origin

Button("Debug Hierarchy") {
    DebugHierarchyService.shared.start()
}
```

## Example Project
The repository includes an Example app demonstrating:
- UIKit Auto Layout & frame-based views.    
- Complex SwiftUI stacks.
- Table views and card collections.
To run: Open Example/Example.xcodeproj and run on any iOS 18+ simulator.

## License
**Origin** is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

