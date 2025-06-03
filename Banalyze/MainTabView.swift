import SwiftUI

struct MainTabView: View {
    let foodItems: [FoodItem] = [
        FoodItem(name: "Banana", imageName: "line.3.crossed.swirl.circle.fill", modelName: "BananaClassifier.mlmodel", placeholderScanImageName: "camera.metering.center.weighted.average"), // Using a more generic icon for banana
        FoodItem(name: "Avocado", imageName: "circle.hexagongrid.fill", modelName: "AvocadoClassifier.mlmodel", placeholderScanImageName: "camera.metering.center.weighted.average"), // Using a more generic icon for avocado
        // FoodItem(name: "Apple", imageName: "apple.logo", modelName: "AppleClassifier.mlmodel", placeholderScanImageName: "camera.fill"), // Example, ensure apple.logo exists or use system name
    ]
    
    // scanHistory property removed

    var body: some View {
        TabView {
            NavigationStack {
                HomePageView(foodItems: foodItems)
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }

            // History Tab and its NavigationStack removed
            
            NavigationStack {
                Form {
                    Section("App Information") {
                        Text("Banalyze v1.0.0")
                        Text("Food Identification App")
                    }
                    Section("Support") {
                        Button("Help & FAQ") {}
                        Button("Contact Us") {}
                    }
                }
                .navigationTitle("Settings")
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape.fill")
            }
        }
        .tint(.green)
    }
}


// Add this at the end of MainTabView.swift

#if DEBUG
struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
    }
}
#endif
