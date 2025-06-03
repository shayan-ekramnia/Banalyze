//
//  ScanResultBox.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import Foundation
import SwiftUICore
import SwiftUI

struct ScanResultBox: View {
    let result: ScannedFoodResult
    let foodItem: FoodItem
    @Binding var showingMoreInfo: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: result.imageName)
                    .resizable().scaledToFit().frame(width: 50, height: 50)
                    .foregroundColor(.green).padding(8)
                    .background(Color.green.opacity(0.1)).clipShape(Circle())
                VStack(alignment: .leading) {
                    Text(result.categoryName).font(.title3).fontWeight(.semibold)
                    Text(result.shortDescription).font(.subheadline).foregroundColor(.secondary).lineLimit(2)
                }
                Spacer()
            }
            Button(action: { showingMoreInfo = true }) {
                Text("More Information")
                    .fontWeight(.semibold).frame(maxWidth: .infinity).padding()
                    .background(Color.green).foregroundColor(.white).cornerRadius(10)
            }
        }
        .padding().background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(12).shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}


// Add this at the end of ScanResultBox.swift

#if DEBUG
struct ScanResultBox_Previews: PreviewProvider {
    static let sampleResult = ScannedFoodResult(
        foodName: "Banana",
        categoryName: "Ripe Banana (Preview)",
        shortDescription: "This banana looks perfectly ripe and ready for a preview.",
        detailedInfo: "Detailed nutrition and benefits would appear here in the full app.",
        imageName: "checkmark.circle.fill" // Use an actual SF Symbol
    )
    static let sampleFoodItem = FoodItem(
        name: "Banana",
        imageName: "line.3.crossed.swirl.circle.fill",
        modelName: "BananaModel.mlmodel",
        placeholderScanImageName: "camera.metering.center.weighted.average"
    )

    static var previews: some View {
        ScanResultBox(
            result: sampleResult,
            foodItem: sampleFoodItem,
            showingMoreInfo: .constant(false) // Use .constant for bindings in previews
        )
        .padding()
        .background(Color(.systemGray6))
        .previewLayout(.sizeThatFits)
        .previewDisplayName("Scan Result Box")
    }
}
#endif
