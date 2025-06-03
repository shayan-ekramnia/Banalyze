//
//  FoodItemCard.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import Foundation
import SwiftUICore
import SwiftUI


struct FoodItemCard: View {
    let foodItem: FoodItem

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: foodItem.imageName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 60, height: 60)
                .foregroundColor(.green)
                .padding(.top, 15)
            Text(foodItem.name)
                .font(.headline)
                .foregroundColor(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            Text("Tap to scan")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.bottom, 15)
        }
        .frame(maxWidth: .infinity)
        .background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.15), radius: 5, x: 0, y: 2)
    }
}

// Add this at the end of FoodItemCard.swift

#if DEBUG
struct FoodItemCard_Previews: PreviewProvider {
    static let sampleFoodItem = FoodItem(
        name: "Preview Banana",
        imageName: "line.3.crossed.swirl.circle.fill", // Use an actual SF Symbol
        modelName: "PreviewBananaModel.mlmodel",
        placeholderScanImageName: "camera.metering.center.weighted.average"
    )

    static var previews: some View {
        FoodItemCard(foodItem: sampleFoodItem)
            .padding() // Add padding to see the card's shadow and shape
            .background(Color(.systemGray5)) // Add a background to better see the card
            .previewLayout(.sizeThatFits) // Or .fixed(width: 200, height: 200)

        FoodItemCard(foodItem: FoodItem(
            name: "Very Long Food Item Name That Might Overflow",
            imageName: "circle.hexagongrid.fill",
            modelName: "LongName.mlmodel",
            placeholderScanImageName: "camera.fill"
        ))
        .padding()
        .background(Color(.systemGray5))
        .previewLayout(.fixed(width: 180, height: 220))
        .previewDisplayName("Long Name Card")
    }
}
#endif
