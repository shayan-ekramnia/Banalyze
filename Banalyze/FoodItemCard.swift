//
//  FoodItemCard.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import SwiftUI

struct FoodItemCard: View {
    let foodItem: FoodItem

    var backgroundColorName: String { foodItem.backgroundColorName }
    var cardImageName: String { foodItem.cardImageName }


    var backgroundColor: Color {
        switch foodItem.name.lowercased() {
        case "banana":
            return Color.yellow
        case "avocado":
            return Color.custompink
        default:
            return Color.gray
        }
    }

    var body: some View {
        ZStack {
            backgroundColor
                .cornerRadius(16)
                .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 4)

            VStack(spacing: 12) {
                Image(foodItem.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                    .padding(.top, 10)

                Text(foodItem.name)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.bottom, 12)
            }
        }
        .frame(height: 180)
    }
}

// Add this at the end of FoodItemCard.swift

#if DEBUG
struct FoodItemCard_Previews: PreviewProvider {
    static let sampleFoodItem = FoodItem(
        name: "Preview Banana",
        imageName: "line.3.crossed.swirl.circle.fill",
        modelName: "PreviewBananaModel.mlmodel",
        placeholderScanImageName: "camera.metering.center.weighted.average",
        backgroundColorName: "Yellow",
        cardImageName: "banana"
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
            placeholderScanImageName: "camera.fill", backgroundColorName: "CustomPink", cardImageName: "avocado"
        ))
        .padding()
        .background(Color(.systemGray5))
        .previewLayout(.fixed(width: 180, height: 220))
        .previewDisplayName("Long Name Card")
    }
}
#endif
