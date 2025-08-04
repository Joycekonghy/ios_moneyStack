//
//  ContentView.swift
//  moneystack
//
//  Created by Joyce Kong on 05/08/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var userData = UserDataManager.shared
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("💰 Tap & Stack")
                    .font(.largeTitle.bold())
                
                Text("High Score: \(userData.highScore)")
                    .font(.title3)
                
                NavigationLink("Play") {
                    GameView()
                }
                .buttonStyle(.borderedProminent)
                
                Button("2x Money (Watch Ad)") {
                    AdManager.shared.showRewardedAd(from: UIApplication.shared.rootViewController!) { success in
                        if success { userData.money += 100 }
                    }
                }
            }
        }
    }
}

// Helper to find root VC
extension UIApplication {
    var rootViewController: UIViewController? {
        connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
            .first { $0.isKeyWindow }?
            .rootViewController
    }
}
