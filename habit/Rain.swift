//
//  Rain.swift
//  habit
//
//  Created by Waseem Abbas on 26/12/2025.
//
import SwiftUI
import Combine

struct RainDrop: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    let speed: CGFloat
    let size: CGFloat
    let opacity: Double
    let trail: Int  // Number of trailing drops for motion blur effect
}

struct CanvasRainView: View {
    @State private var drops: [RainDrop] = []
    @State private var screenSize: CGSize = .zero
    
    let timer = Timer.publish(every: 0.016, on: .main, in: .common).autoconnect() // ~60fps
    
    var body: some View {
        GeometryReader { geometry in
            Canvas { context, size in
                for drop in drops {
                    // Draw trailing circles for motion blur effect
                    for i in 0..<drop.trail {
                        let trailOffset = CGFloat(i) * drop.size * 1.5
                        let trailOpacity = drop.opacity * (1.0 - CGFloat(i) / CGFloat(drop.trail))
                        
                        let circle = Circle()
                            .path(in: CGRect(
                                x: drop.x - drop.size / 2,
                                y: drop.y - trailOffset - drop.size / 2,
                                width: drop.size,
                                height: drop.size
                            ))
                        
                        context.fill(
                            circle,
                            with: .color(.white.opacity(trailOpacity))
                        )
                    }
                }
            }
            .onAppear {
                screenSize = geometry.size
                initializeRain(size: geometry.size)
            }
            .onChange(of: geometry.size) { _ , newSize in
                screenSize = newSize
                initializeRain(size: newSize)
            }
            .onReceive(timer) { _ in
                updateRain()
            }
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }
    
    private func initializeRain(size: CGSize) {
        drops = (0..<150).map { _ in
            createRandomDrop(size: size, randomY: true)
        }
    }
    
    private func createRandomDrop(size: CGSize, randomY: Bool = false) -> RainDrop {
        RainDrop(
            x: CGFloat.random(in: 0...size.width),
            y: randomY ? CGFloat.random(in: -size.height...0) : -20,
            speed: CGFloat.random(in: 7...20),
            size: CGFloat.random(in: 3...6),
            opacity: Double.random(in: 0.4...0.7),
            trail: Int.random(in: 1...4)
        )
    }
    
    private func updateRain() {
        for i in drops.indices {
            drops[i].y += drops[i].speed
            
            // Reset drop when it goes off screen
            if drops[i].y > screenSize.height + 50 {
                drops[i] = createRandomDrop(size: screenSize)
            }
        }
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        CanvasRainView()
    }
}
