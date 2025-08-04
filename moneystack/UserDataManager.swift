import Foundation
import Combine  // Add this import

class UserDataManager: ObservableObject {  // ← Add ObservableObject
    static let shared = UserDataManager()
    private let defaults = UserDefaults.standard
    
    // Mark published properties that should update views
    @Published var money: Int {
        didSet { defaults.set(money, forKey: "money") }
    }
    
    @Published var highScore: Int {
        didSet { defaults.set(highScore, forKey: "highScore") }
    }
    
    @Published var unlockedSkins: [String] {
        didSet { defaults.set(unlockedSkins, forKey: "unlockedSkins") }
    }
    
    private init() {
        // Initialize with default values
        self.money = defaults.integer(forKey: "money")
        self.highScore = defaults.integer(forKey: "highScore")
        self.unlockedSkins = defaults.stringArray(forKey: "unlockedSkins") ?? ["default"]
    }
    
    func unlockSkin(_ skin: String) {
        if !unlockedSkins.contains(skin) {
            unlockedSkins.append(skin)
        }
    }
}
