//
//  ScanResultBox.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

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
        ZStack {
            // 🔹 محتوای اصلی باکس
            VStack(spacing: 12) {
                HStack(alignment: .center, spacing: 12) {
                    Image(foodItem.cardImageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 48, height: 48)
                        .padding(10)
                        .background(Color.green.opacity(0.1))
                        .clipShape(Circle())
//                        .resizabl()
                        .scaledToFit()
                        .frame(width: 48, height: 48)
                        .padding(10)
                        .background(Color.green.opacity(0.1))
                        .clipShape(Circle())
//                        .foregroundColor(.green)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(result.categoryName)
                            .font(.headline)
                        
                        Text(result.shelfStorageLife)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .lineLimit(2)

                    }
                    
                    Spacer()
                }
            }
            .padding(.vertical)
            .padding(.trailing, 60) // فضا برای دکمه سمت راست
            .padding(.leading)
            .background(Color(.systemBackground))
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
            
            // 🔸 دکمه فلش سمت راست وسط
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button(action: {
                        showingMoreInfo = true
                    }) {
                        Image(systemName: "chevron.right")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.black)
                            .frame(width: 40, height: 60)
                            .background(Color.yellow)
                            .cornerRadius(12)
                    }
                }
                Spacer()
            }
            .padding(.trailing)
        }
        .frame(maxWidth: .infinity)
    }
}
// Add this at the end of ScanResultBox.swift

#if DEBUG
struct ScanResultBox_Previews: PreviewProvider {
    static let sampleResult =
        ScannedFoodResult(
            foodName: "Banana",
            categoryName: "Ripe Banana (Preview)",
            shortDescription: "This banana looks perfectly ripe and ready for a preview.",
            detailedInfo: "Detailed nutrition and benefits would appear here in the full app.",
            imageName: "checkmark.circle.fill",
            shelfStorageLife: "2–3 days at room temp, refrigerate to extend"
        )

    static let sampleFoodItem = FoodItem(
        name: "Banana",
        imageName: "line.3.crossed.swirl.circle.fill",
        modelName: "BananaModel.mlmodel",
        placeholderScanImageName: "camera.metering.center.weighted.average",
        backgroundColorName: "Yellow",
        cardImageName: "banana"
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
