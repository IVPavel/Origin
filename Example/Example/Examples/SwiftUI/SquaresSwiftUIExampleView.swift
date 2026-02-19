//
//  SquaresSwiftUIExampleView.swift
//  DebugMenu
//
//  Created by Pavlo Ivanov on 11.12.2025.
//

import SwiftUI

struct SquaresSwiftUIExampleView: View {
    var body: some View {
        VStack(spacing: 30) {
            HStack {
                ZStack {
                    Rectangle()
                        .fill(Color.red)
                        .frame(width: 200, height: 200)
                        .overlay {
                            Text("Lvl1")
                                .padding(2)
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                        }
                    Rectangle()
                        .fill(Color.blue)
                        .frame(width: 100, height: 100)
                        .overlay {
                            Text("Lvl2")
                                .padding(2)
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                        }
                    Rectangle()
                        .fill(Color.green)
                        .frame(width: 50, height: 50)
                        .overlay {
                            Text("Lvl3")
                                .padding(2)
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                        }
                }
                ZStack {
                    Rectangle()
                        .fill(Color.blue)
                        .frame(width: 100, height: 100)
                        .overlay {
                            Text("Lvl1")
                                .padding(2)
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                        }
                    Rectangle()
                        .fill(Color.mint)
                        .frame(width: 50, height: 50)
                        .overlay {
                            Text("Lvl2")
                                .padding(2)
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                        }
                }
            }
            ZStack {
                Rectangle()
                    .fill(Color.cyan)
                    .frame(height: 200)
                    .overlay {
                        Text("Lvl1")
                            .padding(2)
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    }
                Rectangle()
                    .fill(Color.yellow)
                    .frame(height: 100)
                    .overlay {
                        Text("Lvl2")
                            .padding(2)
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    }
                    .padding(.horizontal, 20)
                Rectangle()
                    .fill(Color.indigo)
                    .frame(height: 50)
                    
                    .overlay {
                        Text("Lvl3")
                            .padding(2)
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    }
                    .padding(.horizontal, 40)
            }
                
        }
        .padding(.horizontal, 12)
    }
}

#Preview {
    SquaresSwiftUIExampleView()
}
