//
//  ScanPageView.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import Foundation

import SwiftUI

struct ScanPageView: View {
    let foodItem: FoodItem
    
    @StateObject private var classifier = ImageClassifier()
    @State private var showingMoreInfo = false
    @State private var capturedImage: UIImage?
    @State private var isCameraActive = true // Assume camera is active initially
    @State private var triggerCapture: Bool = false // New state to trigger manual capture
    
    
    init(foodItem: FoodItem) {
        self.foodItem = foodItem
        // This is how @StateObject is typically initialized
        self._classifier = StateObject(wrappedValue: ImageClassifier())
        print("ScanPageView: Runtime init for \(foodItem.name)")
    }
    
#if DEBUG
    // Initializer for previews, allowing injection of a pre-configured classifier
    init(foodItem: FoodItem, previewClassifier: ImageClassifier) {
        self.foodItem = foodItem
        self._classifier = StateObject(wrappedValue: previewClassifier)
        print("ScanPageView: Preview init for \(foodItem.name)")
    }
#endif
    
    var body: some View {
        VStack(spacing: 0) {
            CameraView(capturedImage: $capturedImage, foodItem: foodItem, classifier: classifier, triggerCapture: $triggerCapture)
                .frame(height: 300)
                .cornerRadius(12)
                .shadow(radius: 5)
                .padding(.horizontal)
                .padding(.top, 20)
                .onAppear {
                    classifier.setup(modelName: foodItem.modelName, foodDisplayName: foodItem.name)
                }
            
            ZStack {
                if classifier.isLoading && classifier.scanResult == nil {
                    ProgressView("Analyzing \(foodItem.name)...")
                } else if let result = classifier.scanResult {
                    VStack {
                        Spacer(minLength: 16)
                        ScanResultBox(result: result, foodItem: foodItem, showingMoreInfo: $showingMoreInfo)
                        Spacer(minLength: 16)
                    }
                } else if let errorMessage = classifier.errorMessage {
                    Text("Error: \(errorMessage)")
                } else {
                    InitialScanPromptBox(foodItem: foodItem)
                }
            }
            .frame(height: 220)
            .padding(.horizontal)


            
            Spacer()
            
            Button(action: {
                if !classifier.isLoading {
                    triggerCapture = true
                }
            }) {
                HStack {
                    Image(systemName: "camera.circle.fill")
                    Text(classifier.isLoading ? "Analyzing..." : "Scan Now")
                }
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .padding()
                .background(classifier.isLoading ? Color.gray : Color.green)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            .padding(.horizontal)
            .padding(.bottom, 12)
            .disabled(classifier.isLoading)
        }
        .navigationTitle("Scan \(foodItem.name)")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showingMoreInfo) {
            if let result = classifier.scanResult {
                NavigationStack {
                    MoreInfoPageView(
                        fruitName: result.foodName,
                        ripeness: result.categoryName,
                        fruitImage: foodItem.cardImageName,
                        backgroundColor: foodItem.backgroundColor
                    )

                }
            }
        }



        .onDisappear {
            if !showingMoreInfo {
                classifier.reset()
            }
        }
    }
    
    
    
    // Add this at the end of ScanPageView.swift
    
    
    
#if DEBUG
    struct ScanPageView_Previews: PreviewProvider {
        static let sampleFoodItem = FoodItem(
            name: "Banana",
            imageName: "line.3.crossed.swirl.circle.fill",
            modelName: "BananaClassifier.mlmodel",
            placeholderScanImageName: "camera.metering.center.weighted.average",
            backgroundColorName: "Yellow",         // ← اسم رنگی که توی Assets تعریف کردی
            cardImageName: "banana"                // ← اسم عکس اصلی کارت
        )

        
        static var previews: some View {
            // Scenario 1: Initial state
            NavigationStack {
                ScanPageView(
                    foodItem: sampleFoodItem,
                    previewClassifier: ImageClassifier(foodItemNameForMock: sampleFoodItem.name) // Uses the debug init for a default state
                )
            }
            .previewDisplayName("Scan Page - Initial")
            
            // Scenario 2: With a mock scan result
            NavigationStack {
                ScanPageView(
                    foodItem: sampleFoodItem,
                    previewClassifier: ImageClassifier( // Use the debug init
                        mockScanResult: ScannedFoodResult(
                            foodName: sampleFoodItem.name,
                            categoryName: "Ripe Banana (Preview)",
                            shortDescription: "This is a preview of a ripe banana.",
                            detailedInfo: "Detailed preview information about ripe bananas would go here, including nutritional facts and benefits.",
                            imageName: "checkmark.circle.fill",
                            shelfStorageLife: "2–3 days at room temp, refrigerate to extend"
                        ),

                        foodItemNameForMock: sampleFoodItem.name
                                                      )
                )
            }
            .previewDisplayName("Scan Page - With Result")
            
            // Scenario 3: Loading state
            NavigationStack {
                ScanPageView(
                    foodItem: sampleFoodItem,
                    previewClassifier: ImageClassifier( // Use the debug init
                        mockIsLoading: true,
                        foodItemNameForMock: sampleFoodItem.name
                                                      )
                )
            }
            .previewDisplayName("Scan Page - Loading")
            
            // Scenario 4: Error state
            NavigationStack {
                ScanPageView(
                    foodItem: sampleFoodItem,
                    previewClassifier: ImageClassifier( // Use the debug init
                        mockErrorMessage: "Preview: Could not load classification model. Please try again.",
                        foodItemNameForMock: sampleFoodItem.name
                                                      )
                )
            }
            .previewDisplayName("Scan Page - Error")
        }
    }
#endif
}
