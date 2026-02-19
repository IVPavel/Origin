//
//  ExampleApp.swift
//  Example
//
//  Created by Pavlo Ivanov on 20.02.2026.
//

import SwiftUI

@main
struct ExampleApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .onAppear {
                    FloatingWindowManager.shared.show()
                }
        }
    }
}
