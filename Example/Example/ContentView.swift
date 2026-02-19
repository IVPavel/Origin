//
//  ContentView.swift
//  Example
//
//  Created by Pavlo Ivanov on 20.02.2026.
//

import Origin
import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            Form {
                NavigationLink {
                    AnyUIViewContentRepresentable {
                        SquaresFrameLayoutExampleUIView()
                    }
                } label: {
                    Text("Squares (UIKit frame layout)")
                }
                
                NavigationLink {
                    AnyUIViewContentRepresentable {
                        ItemsAutoLayoutExampleUIView()
                    }
                } label: {
                    Text("UIView Items (UIKit autolayout)")
                }
                
                NavigationLink {
                    AnyUIViewContentRepresentable {
                        TableViewAutoLayoutExample()
                    }
                } label: {
                    Text("UITableView (UIKit autolayout)")
                }
                
                NavigationLink {
                    SquaresSwiftUIExampleView()
                } label: {
                    Text("Squares (SwiftUI)")
                }
                
                NavigationLink {
                    CardCollectionExampleView()
                } label: {
                    Text("Card collection (SwiftUI)")
                }
            }
            .navigationTitle("Examples")
        }
    }
}
