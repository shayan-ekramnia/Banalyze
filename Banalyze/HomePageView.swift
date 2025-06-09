//
//  HomePageView.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import SwiftUI

struct HomePageView: View {
    let foodItems: [FoodItem]
    
    @State private var searchText: String = ""
    
    private var filteredItems: [FoodItem] {
        if searchText.isEmpty {
            return foodItems
        } else {
            return foodItems.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }

    private var gridItemLayout: [GridItem] {
        return [GridItem(.flexible(), spacing: 16), GridItem(.flexible(), spacing: 16)]
    }


    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Text("Select Food to Analyze")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding([.horizontal, ])

                LazyVGrid(columns: gridItemLayout, spacing: 20) {
                    ForEach(filteredItems) { item in
                        NavigationLink(value: item) {
                            FoodItemCard(foodItem: item)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Banalyze")
        .navigationDestination(for: FoodItem.self) { foodItem in
            ScanPageView(foodItem: foodItem)
        }
        .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search food...")
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }
}


// Add this at the end of HomePageView.swift

#if DEBUG
struct HomePageView_Previews: PreviewProvider {
    static let previewFoodItems: [FoodItem] = [
        FoodItem(
            name: "Banana",
            imageName: "line.3.crossed.swirl.circle.fill",
            modelName: "BananaClassifier.mlmodel",
            placeholderScanImageName: "camera.metering.center.weighted.average",
            backgroundColorName: "Yellow",
            cardImageName: "banana"
        ),
        FoodItem(
            name: "Avocado",
            imageName: "circle.hexagongrid.fill",
            modelName: "AvocadoClassifier.mlmodel",
            placeholderScanImageName: "camera.metering.center.weighted.average",
            backgroundColorName: "CustomPink",
            cardImageName: "avocado"
        ),
        FoodItem(
            name: "Apple",
            imageName: "apple.logo",
            modelName: "AppleClassifier.mlmodel",
            placeholderScanImageName: "camera.metering.center.weighted.average",
            backgroundColorName: "Red",
            cardImageName: "apple"
        )
    ]


    static var previews: some View {
        // It's good to preview HomePageView within a NavigationStack
        // as it's designed to be used within one in MainTabView.
        NavigationStack {
            HomePageView(foodItems: previewFoodItems)
        }
        .previewDisplayName("Home Page")

        // You can also add previews for different device sizes or states
        NavigationStack {
            HomePageView(foodItems: [previewFoodItems[0]]) // Preview with a single item
        }
        .previewDisplayName("Home Page (Single Item)")
    }
}
#endif
