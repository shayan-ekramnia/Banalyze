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
                //            Text("Scan \(foodItem.name)")
                //                .font(.title2).bold()
                //                .padding(.top)
                //                .padding(.bottom, 10)
                
                if isCameraActive {
                    // Pass the triggerCapture binding to CameraView
                    CameraView(capturedImage: $capturedImage, foodItem: foodItem, classifier: classifier, triggerCapture: $triggerCapture)
//                     .frame(height: UIScreen.main.bounds.height * 0.45) // Adjusted height
                        .frame(height: 300)
                        .cornerRadius(12)
                        .shadow(radius: 5)
                        .padding(.horizontal)
                        .padding(.top, 20)
                        .onAppear {
                            classifier.setup(modelName: foodItem.modelName, foodDisplayName: foodItem.name)
                        }
                }
                else {
                    VStack {
                        Image(systemName: "camera.slash.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 80)
                            .foregroundColor(.gray)
                        Text("Camera is unavailable or permission was denied.")
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding()
                        Button("Open Settings") {
                            if let url = URL(string: UIApplication.openSettingsURLString) {
                                UIApplication.shared.open(url)
                            }
                        }
                        .padding()
                    }
                    .frame(height: UIScreen.main.bounds.height * 0.45)
                    .padding()
                }
                
                // "Scan Now" Button
                //            Button(action: {
                //                if !classifier.isLoading { // Prevent multiple rapid scans
                //                    triggerCapture = true // Set the trigger for CameraView
                //                }
                //            }) {
                //                HStack {
                //                    Image(systemName: "camera.circle.fill")
                //                    Text(classifier.isLoading ? "Analyzing..." : "Scan Now")
                //                }
                //                .fontWeight(.semibold)
                //                .frame(maxWidth: .infinity)
                //                .padding()
                //                .background(classifier.isLoading ? Color.gray : Color.blue) // Change color when loading
                //                .foregroundColor(.white)
                //                .cornerRadius(10)
                //            }
                //            .padding(.horizontal)
                //            .padding(.top, 15)
                //            .disabled(classifier.isLoading) // Disable button while loading
                
                
                // Results Box
                if classifier.isLoading && classifier.scanResult == nil { // Show loading only if no prior result
                    VStack {
                        ProgressView("Analyzing \(foodItem.name)...")
                            .padding()
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, minHeight: 150) // Give it some min height
                    .padding()
                    .background(Color(.secondarySystemGroupedBackground))
                    .cornerRadius(12)
                    .shadow(radius: 3)
                    .padding()
                } else if let result = classifier.scanResult {
                    ScanResultBox(result: result, foodItem: foodItem, showingMoreInfo: $showingMoreInfo)
                        .padding()
                } else if let errorMessage = classifier.errorMessage {
                    VStack(spacing: 10) {
                        Image(systemName: "exclamationmark.triangle.fill").font(.largeTitle).foregroundColor(.red)
                        Text("Scan Error").font(.headline)
                        Text(errorMessage).font(.caption).foregroundColor(.gray).multilineTextAlignment(.center).padding(.horizontal)
                        Button("Retry Setup") { // Changed button to retry setup
                            classifier.setup(modelName: foodItem.modelName, foodDisplayName: foodItem.name)
                            
                        }
                        .padding(.top, 15)
                        .buttonStyle(.borderedProminent)
                        .tint(.orange)
                    }
                    .frame(maxWidth: .infinity, minHeight: 150)
                    .padding()
                    .background(Color(.secondarySystemGroupedBackground))
                    .cornerRadius(12)
                    .shadow(radius: 3)
                    .padding()
                }
                else {
                    InitialScanPromptBox(foodItem: foodItem)
                        .padding()
                }
                
                
                // "Scan Now" Button
                
                Button(action: {
                    if !classifier.isLoading { // Prevent multiple rapid scans
                        triggerCapture = true // Set the trigger for CameraView
                    }
                }) {
                    HStack {
                        Image(systemName: "camera.circle.fill")
                        Text(classifier.isLoading ? "Analyzing..." : "Scan Now")
                    }
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(classifier.isLoading ? Color.gray : Color.blue) // Change color when loading
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                .padding(.horizontal)
                //                .padding(.top, 5 )
                .disabled(classifier.isLoading) // Disable button while loading
                .padding(.bottom, 30)
                
                Spacer()
        }
        .navigationTitle("Scan \(foodItem.name)")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showingMoreInfo) {
            if let result = classifier.scanResult {
                MoreInfoPageView(result: result)
            }
        }
        .onAppear {
            // Moved setup to CameraView's onAppear or initial ScanPageView onAppear
            // classifier.setup(modelName: foodItem.modelName, foodDisplayName: foodItem.name)
        }
        .onDisappear {
            if !showingMoreInfo { // Only reset if not navigating to more info
                classifier.reset()
            }
        }
    }
}


// Add this at the end of ScanPageView.swift



#if DEBUG
struct ScanPageView_Previews: PreviewProvider {
    static let sampleFoodItem = FoodItem(
        name: "Banana",
        imageName: "line.3.crossed.swirl.circle.fill", // Ensure this SF Symbol exists
        modelName: "BananaClassifier.mlmodel",
        placeholderScanImageName: "camera.metering.center.weighted.average" // Ensure this SF Symbol exists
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
                        imageName: "checkmark.circle.fill" // Ensure this SF Symbol exists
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
