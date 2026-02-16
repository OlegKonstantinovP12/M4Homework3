//
//  ImageCache.swift
//  M4Homework3
//
//  Created by Oleg Konstantinov on 16.02.2026.
//

import UIKit

final class ImageCache {
    static let shared = NSCache<NSString, NSData>()
    
    private init() {
        ImageCache.shared.countLimit = 50 // лимит 50 изображений
        ImageCache.shared.totalCostLimit = 1 * 1024 * 1024 // 1Мб
    }
}
