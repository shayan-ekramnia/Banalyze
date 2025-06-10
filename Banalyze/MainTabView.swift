import SwiftUI

struct MainTabView: View {
    let foodItems: [FoodItem] = [
        FoodItem(
            name: "Banana",
            imageName: "banana",
            modelName: "BananaClassifier.mlmodel",
            placeholderScanImageName: "camera.metering.center.weighted.average",
            backgroundColorName: "Yellow",
            cardImageName: "banana"
        ),
        FoodItem(
            name: "Avocado",
            imageName: "avocado",
            modelName: "AvocadoClassifier.mlmodel",
            placeholderScanImageName: "camera.metering.center.weighted.average",
            backgroundColorName: "CustomPink",
            cardImageName: "avocado"
        ),
        FoodItem(
            name: "Mango",
            imageName: "mango",
            modelName: "MangoClassifier.mlmodel",
            placeholderScanImageName: "camera.metering.center.weighted.average",
            backgroundColorName: "Custommango",
            cardImageName: "mango"
        ),
        FoodItem(
            name: "Tomato",
            imageName: "tomato",
            modelName: "TomatoClassifier.mlmodel",
            placeholderScanImageName: "camera.metering.center.weighted.average",
            backgroundColorName: "Customtomato",
            cardImageName: "tomato"
        ),
        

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
                        Text("Banalize v1.0.0")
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
