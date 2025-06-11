//
//  ScannedFoodResult.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import Foundation

// Defines the structure for the result obtained after scanning and classifying a food item.
struct ScannedFoodResult: Identifiable {
    let id = UUID() // Unique identifier for the scan result.
    let foodName: String // Original name of the food (e.g., "Banana")
    let categoryName: String // Classified category (e.g., "Ripe Banana", "Overripe Avocado").
    let shortDescription: String // A brief description of the category.
    let detailedInfo: String // Detailed information including nutrition, benefits, etc.
    let imageName: String // Image representing the scanned category.
    let shelfStorageLife: String // ✅ NEW: Shelf life info from the database
}
