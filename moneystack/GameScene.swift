import SpriteKit
import AVFoundation

class GameScene: SKScene {
    private var moneyLabel = SKLabelNode()
    private var currentBlock = SKSpriteNode()
    private var lastBlock = SKSpriteNode()
    private var money = 0
    private var audioPlayer = AVAudioPlayer()
    
    override func didMove(to view: SKView) {
        setupGame()
        playBackgroundMusic()
    }
    
    func setupGame() {
        backgroundColor = .black
        physicsWorld.gravity = CGVector(dx: 0, dy: -5)
        
        moneyLabel = SKLabelNode(text: "$0")
        moneyLabel.position = CGPoint(x: frame.midX, y: frame.maxY - 70)
        addChild(moneyLabel)
        
        spawnBlock()
    }
    
    func spawnBlock() {
        currentBlock = SKSpriteNode(color: randomColor(), size: CGSize(width: 100, height: 30))
        currentBlock.position = CGPoint(x: frame.midX, y: frame.maxY - 100)
        currentBlock.physicsBody = SKPhysicsBody(rectangleOf: currentBlock.size)
        currentBlock.physicsBody?.isDynamic = false
        addChild(currentBlock)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        currentBlock.physicsBody?.isDynamic = true
        playSound("drop")
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.checkStack()
            self.spawnBlock()
        }
    }
    
    func checkStack() {
        if currentBlock.frame.intersects(lastBlock.frame) {
            money += 1
            moneyLabel.text = "$\(money)"
            run(SKAction.sequence([
                SKAction.run { self.playSound("success") },
                SKAction.run { self.spawnParticles() }
            ]))
        } else {
            gameOver()
        }
        lastBlock = currentBlock
    }
    
    func gameOver() {
        playSound("fail")
        UserDataManager.shared.highScore = max(money, UserDataManager.shared.highScore)
        
        if money % 5 == 0 { // Show ad every 5 attempts
            AdManager.shared.showInterstitial(from: view!.window!.rootViewController!)
        }
        
        let gameOverNode = SKLabelNode(text: "Game Over! Tap to restart")
        gameOverNode.position = CGPoint(x: frame.midX, y: frame.midY)
        addChild(gameOverNode)
        
        isUserInteractionEnabled = false
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.isUserInteractionEnabled = true
            self.removeAllChildren()
            self.setupGame()
        }
    }
    
    // MARK: - Satisfying Effects
    func spawnParticles() {
        let particles = SKEmitterNode(fileNamed: "SparkParticle.sks")!
        particles.position = currentBlock.position
        addChild(particles)
        particles.run(SKAction.sequence([SKAction.wait(forDuration: 1), SKAction.removeFromParent()]))
    }
    
    func playSound(_ name: String) {
        guard let url = Bundle.main.url(forResource: name, withExtension: "mp3") else { return }
        try? audioPlayer = AVAudioPlayer(contentsOf: url)
        audioPlayer.play()
    }
    
    func playBackgroundMusic() {
        guard let url = Bundle.main.url(forResource: "background", withExtension: "mp3") else { return }
        try? audioPlayer = AVAudioPlayer(contentsOf: url)
        audioPlayer.numberOfLoops = -1
        audioPlayer.play()
    }
    
    func randomColor() -> UIColor {
        let colors: [UIColor] = [.systemRed, .systemBlue, .systemGreen, .systemYellow]
        return colors.randomElement()!
    }
}
