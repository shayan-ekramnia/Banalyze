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
        VStack(alignment: .center, spacing: 20) {
            
            Image(systemName: foodItem.placeholderScanImageName)
                .resizable()
                .scaledToFit()
                .frame(width: 90, height: 90)
                .foregroundColor(.gray)
                .padding(.bottom)
            Text("Ready to Scan \(foodItem.name)")
                .font(.title3).fontWeight(.semibold)
            Text("Point your camera at the \(foodItem.name.lowercased()) and tap 'Scan Now'.")
                .font(.subheadline).foregroundColor(.secondary)
                .multilineTextAlignment(.center).padding(.horizontal)
        }
//        .frame(height: UIScreen.main.bounds.height * 0.20)
//        .frame(maxWidth: .infinity, minHeight: 150) // Give it some min height
//        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(12)
        .shadow(radius: 3)
        .padding()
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
