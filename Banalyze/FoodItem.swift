//
//  FoodItem.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import Foundation

struct FoodItem: Identifiable, Hashable {
    let id = UUID() // Unique identifier for each food item.
    let name: String // Name of the food (e.g., "Banana", "Avocado").
    let imageName: String // System name for an SF Symbol or asset name for a custom image.
    let modelName: String // Filename of the Core ML model associated with this food (e.g., "BananaClassifier.mlmodel").
    let placeholderScanImageName: String // Image to show on the scan page before actual scan result.
    
    let backgroundColorName: String
    let cardImageName: String

}
