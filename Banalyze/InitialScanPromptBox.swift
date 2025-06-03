//
//  InitialScanPromptBox.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import Foundation
import SwiftUICore
import SwiftUI

struct InitialScanPromptBox: View {
    let foodItem: FoodItem

    var body: some View {
        VStack(alignment: .center, spacing: 12) {
            Image(systemName: foodItem.placeholderScanImageName)
                .resizable().scaledToFit().frame(width: 60, height: 60)
                .foregroundColor(.gray).padding(.bottom, 5)
            Text("Ready to Scan \(foodItem.name)")
                .font(.title3).fontWeight(.semibold)
            Text("Point your camera at the \(foodItem.name.lowercased()) and tap 'Scan Now'.")
                .font(.subheadline).foregroundColor(.secondary)
                .multilineTextAlignment(.center).padding(.horizontal)
        }
        .padding().frame(maxWidth: .infinity, minHeight: 150) // Ensure it takes some space
        .background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(12).shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}


// Add this at the end of InitialScanPromptBox.swift

#if DEBUG
struct InitialScanPromptBox_Previews: PreviewProvider {
    static let sampleFoodItem = FoodItem(
        name: "Avocado",
        imageName: "circle.hexagongrid.fill",
        modelName: "AvocadoModel.mlmodel",
        placeholderScanImageName: "camera.metering.center.weighted.average"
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
