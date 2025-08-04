import
GoogleMobileAds

class AdManager: NSObject, FullScreenContentDelegate {
    static let shared = AdManager()
    private var interstitial: InterstitialAd?
    private var rewardedAd: RewardedAd?
    
    func loadInterstitial() {
        let request = Request()
        InterstitialAd.load(with: "ca-app-pub-3940256099942544/4411468910", request: request) { [weak self] ad, error in
            if let error = error { print("Interstitial failed: \(error)"); return }
            self?.interstitial = ad
        }
    }
    
    func loadRewardedAd() {
        let request = Request()
        RewardedAd.load(with: "ca-app-pub-3940256099942544/1712485313", request: request) { [weak self] ad, error in
            if let error = error { print("Rewarded failed: \(error)"); return }
            self?.rewardedAd = ad
        }
    }
    
    func showInterstitial(from viewController: UIViewController) {
        if let interstitial = interstitial {
            interstitial.present(from: viewController)
        } else {
            print("Interstitial not ready")
            loadInterstitial()
        }
    }
    
    func showRewardedAd(from viewController: UIViewController, completion: @escaping (Bool) -> Void) {
        if let rewardedAd = rewardedAd {
            rewardedAd.present(from: viewController) {
                completion(true) // User earned reward
            }
        } else {
            print("Rewarded not ready")
            completion(false)
        }
    }
}//
//  AdManager.swift
//  moneystack
//
//  Created by Joyce Kong on 05/08/2025.
//

