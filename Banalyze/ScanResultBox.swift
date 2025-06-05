//
//  ScanResultBox.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import SwiftUI

struct ScanResultBox: View {
    let result: ScannedFoodResult
    let foodItem: FoodItem
    @Binding var showingMoreInfo: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .center, spacing: 12) {
                Image(systemName: result.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 48, height: 48)
                    .padding(10)
                    .background(Color.green.opacity(0.1))
                    .clipShape(Circle())
                    .foregroundColor(.green)
                    .frame(maxHeight: .infinity, alignment: .top)


                VStack(alignment: .leading, spacing: 4) {
                    Text(result.categoryName)
                        .font(.title3)
                        .fontWeight(.bold)

                    Text(result.shortDescription)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }

                Spacer()
            }

            Button(action: { showingMoreInfo = true }) {
                HStack {
                    Spacer()
                    Text("More Information")
                        .fontWeight(.semibold)
                    Image(systemName: "chevron.right")
                    Spacer()
                }
                .padding()
                .background(Color.yellow)
                .foregroundColor(.black)
                .cornerRadius(12)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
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
