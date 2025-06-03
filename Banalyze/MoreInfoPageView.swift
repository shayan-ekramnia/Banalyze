//
//  MoreInfoPageView.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import Foundation

import SwiftUI

struct MoreInfoPageView: View {
    let result: ScannedFoodResult
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack(spacing: 15) {
                        Image(systemName: result.imageName)
                            .resizable().scaledToFit().frame(width: 80, height: 80)
                            .foregroundColor(.green).padding(12)
                            .background(Color.green.opacity(0.15))
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                        VStack(alignment: .leading) {
                            Text(result.foodName).font(.title2).foregroundColor(.gray)
                            Text(result.categoryName).font(.largeTitle).bold().foregroundColor(.primary)
                        }
                        Spacer()
                    }
                    .padding(.top)
                    Text(result.shortDescription).font(.headline).foregroundColor(.secondary)
                    Divider()
                    Text("Details").font(.title2).fontWeight(.semibold)
                    Text(result.detailedInfo).font(.body).lineSpacing(5)
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Food Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                    .foregroundColor(.green)
                }
            }
        }
    }
}


// Add this at the end of MoreInfoPageView.swift

#if DEBUG
struct MoreInfoPageView_Previews: PreviewProvider {
    static let sampleResult = ScannedFoodResult(
        foodName: "Avocado",
        categoryName: "Perfectly Ripe Avocado (Preview)",
        shortDescription: "This avocado is at its peak ripeness, ideal for a preview.",
        detailedInfo: "Avocados are rich in healthy fats, fiber, and various vitamins.\n\nNutritional Value (Preview):\n- Calories: ~160\n- Fat: ~15g\n- Fiber: ~7g\n\nHealth Benefits (Preview):\n- Heart-healthy.\n- Good for digestion.",
        imageName: "leaf.fill" // Use an actual SF Symbol
    )

    static var previews: some View {
        // MoreInfoPageView is designed to be presented, often in a NavigationView.
        MoreInfoPageView(result: sampleResult)
            .previewDisplayName("More Info Page")
    }
}
#endif
