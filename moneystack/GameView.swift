//
//  GameView.swift
//  moneystack
//
//  Created by Joyce Kong on 05/08/2025.
//

import SwiftUI
import SpriteKit

struct GameView: View {
    // 1. Create your game scene
    var scene: SKScene {
        let scene = GameScene() // Your existing GameScene class
        scene.size = CGSize(
            width: UIScreen.main.bounds.size.width,
            height: UIScreen.main.bounds.size.height
        )
        scene.scaleMode = .fill
        return scene
    }
    
    // 2. Add environment for dismissing the view
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            // 3. SpriteKit Container
            SpriteView(scene: scene)
                .ignoresSafeArea()
                .statusBarHidden()
            
            // 4. Overlay UI (optional)
            VStack {
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.backward.circle.fill")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                    }
                    .padding()
                    Spacer()
                }
                Spacer()
            }
        }
        .navigationBarHidden(true)
    }
}
