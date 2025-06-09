//
//  InitialScanPromptBox.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import SwiftUI

struct InitialScanPromptBox: View {
    let foodItem: FoodItem

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "viewfinder")
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 50)
                .foregroundColor(.gray)

            Text("Ready to Scan \(foodItem.name)")
                .font(.headline)

            Text("Point your camera at the \(foodItem.name.lowercased()) and tap 'Scan Now'.")
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
        }
        .padding(.vertical)
        .frame(maxWidth: .infinity)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 2)
    }
}

// Add this at the end of InitialScanPromptBox.swift

#if DEBUG
struct InitialScanPromptBox_Previews: PreviewProvider {
    static let sampleFoodItem = FoodItem(
        name: "Avocado",
        imageName: "circle.hexagongrid.fill",
        modelName: "AvocadoModel.mlmodel",
        placeholderScanImageName: "camera.metering.center.weighted.average",
        backgroundColorName: "CustomPink",
        cardImageName: "avocado"
    )

    static var previews: some View {
        InitialScanPromptBox(foodItem: sampleFoodItem)
            .padding()
            .background(Color(.systemGray6))
            .previewLayout(.sizeThatFits)
            .previewDisplayName("Initial Scan Prompt")
    }
}
#endif
