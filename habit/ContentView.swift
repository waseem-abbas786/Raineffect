//
//  ContentView.swift
//  habit
//
//  Created by Waseem Abbas on 25/12/2025.
//

import SwiftUI

struct ContentView: View {
       var body: some View {
           ZStack {
               CanvasRainView()

               VStack {
                   RoundedRectangle(cornerRadius: 25)
                       .fill(.indigo)
                       .frame(maxWidth: .infinity)
                       .frame(height: 450)
                       .overlay(
                              VStack(spacing: 16) {
                                  Text("Today forecast")
                                      .font(.title2)
                                      .fontWeight(.bold)
                                      .foregroundColor(.white)

                                  Text("Heavy Raining")
                                      .foregroundColor(.white.opacity(0.8))
                              }
                              .padding()
                       )
               }
               .frame(maxHeight: .infinity, alignment: .bottom)
           }
       }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        ContentView()
    }
  
}
