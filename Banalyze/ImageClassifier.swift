//
//  ImageClassifier.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import Foundation

// This class is responsible for loading and using Core ML models for image classification.
// IMPORTANT: This is a placeholder implementation. You need to integrate your actual
// .mlmodel files and Core ML prediction logic here.
import CoreML
import Vision
import UIKit // For UIImage

class ImageClassifier: ObservableObject {
    
    
    // Default initializer for runtime use
    init() {
        // Your existing init() logic, or leave empty if setup() handles everything.
        print("ImageClassifier: Runtime init")
    }

    #if DEBUG
    // Initializer for previews to set mock states
    init(mockScanResult: ScannedFoodResult? = nil, mockIsLoading: Bool = false, mockErrorMessage: String? = nil, foodItemNameForMock: String = "Food") {
        print("ImageClassifier: Preview init - isLoading: \(mockIsLoading), error: \(mockErrorMessage != nil), result: \(mockScanResult != nil) for \(foodItemNameForMock)")
        self.scanResult = mockScanResult
        self.isLoading = mockIsLoading
        self.errorMessage = mockErrorMessage
        // Note: We don't load a real model here, this is purely for UI state preview.
        // If the preview also needs to call setup(), that can be done after this init
        // by the preview code if necessary, but typically for UI state, it's not needed.
    }
    #endif

    // Published property to hold the latest scan result.
    // Views can subscribe to this to update when a new classification is made.
    @Published var scanResult: ScannedFoodResult?
    @Published var isLoading: Bool = false // To indicate processing
    @Published var errorMessage: String? // To show any errors

    private var currentModelName: String?
    private var visionModel: VNCoreMLModel?

    // Function to set up the classifier with a specific model.
    // This should be called when a food item is selected.
    func setup(modelName: String, foodDisplayName: String) {
        self.currentModelName = modelName
        self.scanResult = nil // Reset previous result
        self.errorMessage = nil
        self.isLoading = false // Ensure loading is reset

        // Construct the URL for the Core ML model file.
        // Models must be compiled (e.g., BananaClassifier.mlmodelc) and added to the app bundle.
        guard let modelURL = Bundle.main.url(forResource: modelName.replacingOccurrences(of: ".mlmodel", with: ""), withExtension: "mlmodelc") else {
            print("Error: Model file not found for \(modelName). Ensure it's compiled and added to the target.")
            self.errorMessage = "Model file '\(modelName)' not found. Please check the project setup."
            return
        }

        do {
            // Load the Core ML model.
            let model = try MLModel(contentsOf: modelURL)
            // Create a VNCoreMLModel from the MLModel.
            self.visionModel = try VNCoreMLModel(for: model)
            print("Successfully loaded model: \(modelName)")
        } catch {
            print("Error loading model \(modelName): \(error)")
            self.errorMessage = "Error loading model '\(modelName)': \(error.localizedDescription)"
            self.visionModel = nil
        }
    }

    // Function to classify an image (UIImage).
    // This function will be called with frames from the camera.
    func classifyImage(_ image: UIImage, foodItem: FoodItem) {
        guard let visionModel = self.visionModel else {
            print("Error: Vision model not loaded for \(currentModelName ?? "unknown model").")
            self.errorMessage = "Classifier not ready for \(foodItem.name)."
            self.scanResult = ScannedFoodResult(
                foodName: foodItem.name,
                categoryName: "Error",
                shortDescription: "Could not perform scan. Model not loaded.",
                detailedInfo: "The image classification model for \(foodItem.name) failed to load. Please ensure the model '\(foodItem.modelName)' is correctly configured in the app.",
                imageName: "exclamationmark.triangle.fill"
            )
            return
        }
        
        guard let ciImage = CIImage(image: image) else {
            print("Error: Could not convert UIImage to CIImage.")
            self.errorMessage = "Invalid image format for scanning."
            return
        }

        isLoading = true
        errorMessage = nil

        // Create a Vision request.
        let request = VNCoreMLRequest(model: visionModel) { [weak self] request, error in
            DispatchQueue.main.async {
                self?.isLoading = false
                if let error = error {
                    print("Error during classification: \(error.localizedDescription)")
                    self?.errorMessage = "Classification error: \(error.localizedDescription)"
                    self?.scanResult = ScannedFoodResult(
                        foodName: foodItem.name,
                        categoryName: "Scan Failed",
                        shortDescription: "Could not analyze the image.",
                        detailedInfo: "An error occurred during the image classification process: \(error.localizedDescription)",
                        imageName: "xmark.octagon.fill"
                    )
                    return
                }

                guard let results = request.results as? [VNClassificationObservation], let topResult = results.first else {
                    print("No classification results or invalid result type.")
                    self?.errorMessage = "No classification results."
                    self?.scanResult = ScannedFoodResult(
                        foodName: foodItem.name,
                        categoryName: "Unknown",
                        shortDescription: "Could not determine the category.",
                        detailedInfo: "The image classification model did not return a recognizable category for the \(foodItem.name).",
                        imageName: "questionmark.circle.fill"
                    )
                    return
                }

                let classificationIdentifier = topResult.identifier
                let confidence = topResult.confidence
                
                // CRITICAL DEBUGGING STEP: Check your Xcode console for this output!
                // This tells you exactly what your model is predicting.
                print("Top classification: '\(classificationIdentifier)' with confidence: \(String(format: "%.2f", confidence * 100))%")

                var categoryName = "\(classificationIdentifier.capitalized) \(foodItem.name)"
                var shortDesc = "This is a \(classificationIdentifier) \(foodItem.name)."
                var detailed = "Detailed information about \(classificationIdentifier) \(foodItem.name):\n\nNutrition: Placeholder nutrition data.\n\nBenefits: Placeholder benefits data."
                var resultImageName = foodItem.imageName

                // --- BEGIN MOCK DATA (Updated Categories) ---
                if foodItem.name == "Banana" {
                    let lowercasedIdentifier = classificationIdentifier.lowercased()
                    switch lowercasedIdentifier {
                    case "freshripe":
                        categoryName = "Fresh Ripe Banana"
                        shortDesc = "This banana is fresh and perfectly ripe."
                        detailed = "Fresh ripe bananas are sweet and ideal for immediate consumption.\n\nNutritional Value: Excellent source of potassium, vitamin B6, and vitamin C.\n\nHealth Benefits: Provides quick energy, supports digestion, and heart health."
                        resultImageName = "checkmark.seal.fill"
                    case "freshunripe":
                        categoryName = "Fresh Unripe Banana"
                        shortDesc = "This banana is fresh but still unripe and firm."
                        detailed = "Fresh unripe bananas are starchy and less sweet. Good for cooking or allowing to ripen further.\n\nNutritional Value: High in resistant starch, which is good for gut health.\n\nHealth Benefits: Promotes satiety, may improve insulin sensitivity."
                        resultImageName = "hourglass.tophalf.fill"
                    case "overripe":
                        categoryName = "Overripe Banana"
                        shortDesc = "This banana is overripe, very soft and sweet."
                        detailed = "Overripe bananas are best for baking (banana bread), smoothies, or freezing.\n\nNutritional Value: Higher sugar content, increased antioxidant levels.\n\nHealth Benefits: Easier to digest for some, may contain TNF (Tumor Necrosis Factor)."
                        resultImageName = "exclamationmark.triangle.fill"
                    case "ripe":
                        categoryName = "Ripe Banana"
                        shortDesc = "This banana is ripe and ready to eat."
                        detailed = "Ripe Bananas are a great source of potassium and natural sugars.\n\nNutritional Value (per medium banana):\n- Calories: ~105\n- Potassium: ~422mg\n- Vitamin C: ~17% DV\n- Vitamin B6: ~20% DV\n\nHealth Benefits:\n- Boosts energy levels.\n- Supports heart health.\n- Aids in digestion."
                        resultImageName = "checkmark.circle.fill"
                    case "rotten":
                        categoryName = "Rotten Banana"
                        shortDesc = "This banana is rotten and should not be consumed."
                        detailed = "Rotten bananas may have mold, a foul smell, or be excessively mushy and dark. Discard immediately.\n\nWarning: Consuming rotten fruit can lead to foodborne illness."
                        resultImageName = "trash.fill"
                    case "unripe":
                        categoryName = "Unripe Banana"
                        shortDesc = "This banana is unripe and firm."
                        detailed = "Unripe Bananas are higher in resistant starch, which can be beneficial for gut health.\n\nNutritional Value:\n- More resistant starch.\n- Lower glycemic index.\n\nHealth Benefits:\n- Promotes satiety.\n- Feeds beneficial gut bacteria."
                        resultImageName = "hourglass.bottomhalf.fill"
                    default:
                        // This case is hit if the model outputs an identifier for "Banana"
                        // that isn't one of the above explicit cases.
                        print("Unhandled banana classification: '\(lowercasedIdentifier)'. Displaying as 'Unclassified'.")
                        categoryName = "Banana (Unclassified)"
                        shortDesc = "Model output: '\(lowercasedIdentifier)'. This state is not specifically handled."
                        detailed = "The model classified this banana as '\(lowercasedIdentifier)' with \(String(format: "%.2f", confidence * 100))% confidence. This specific category isn't mapped to detailed information in the app. Please check your model's output labels or update the app to handle this category."
                        resultImageName = "questionmark.square.dashed" // A distinct icon for unhandled cases
                    }
                } else if foodItem.name == "Avocado" {
                     switch classificationIdentifier.lowercased() {
                    case "hard_unripe": // Example identifier
                        categoryName = "Hard (Unripe) Avocado"
                        shortDesc = "This avocado is hard and needs several days to ripen."
                        detailed = "Hard avocados are very firm to the touch. Store at room temperature, or place in a paper bag with an apple to speed up ripening (typically 3-5 days).\n\nUsage: Not ready for eating. Wait until it yields to gentle pressure."
                        resultImageName = "shield.lefthalf.filled"
                    case "breaking_firm_ripe": // Example identifier
                        categoryName = "Breaking (Firm Ripe) Avocado"
                        shortDesc = "This avocado is firm ripe, good for slicing."
                        detailed = "Firm ripe avocados yield slightly to gentle pressure. They will be ripe in 1-2 days if left at room temperature.\n\nUsage: Good for salads, slicing, or if you prefer a firmer texture. Will soften further."
                        resultImageName = "timelapse"
                    case "ripe":
                        categoryName = "Ripe Avocado"
                        shortDesc = "This avocado is ripe and ready to eat."
                        detailed = "Ripe avocados yield to gentle pressure and are perfect for immediate consumption.\n\nNutritional Value (per medium avocado):\n- Calories: ~234\n- Healthy Fats (Monounsaturated): ~21g\n- Fiber: ~10g\n- Potassium: ~14% DV\n\nUsage: Ideal for guacamole, toast, smoothies, or eating plain."
                        resultImageName = "leaf.fill"
                    case "very_ripe_soft": // Example identifier
                        categoryName = "Very Ripe (Soft) Avocado"
                        shortDesc = "This avocado is very ripe and soft."
                        detailed = "Very ripe avocados are quite soft and should be used immediately. Check carefully for bruising.\n\nUsage: Best for creamy applications like guacamole or smoothies, as they mash easily."
                        resultImageName = "drop.fill"
                     case "overripe_past_best": // Example identifier
                        categoryName = "Overripe (Past Best) Avocado"
                        shortDesc = "This avocado is overripe and may have spoilage."
                        detailed = "Overripe avocados may have significant browning, a stringy texture, or an off-flavor/smell. Inspect carefully before use. Small brown spots can sometimes be cut away, but discard if extensively spoiled.\n\nWarning: If it smells sour or has mold, do not consume."
                        resultImageName = "hand.thumbsdown.fill"
                    default:
                        let lowercasedIdentifier = classificationIdentifier.lowercased()
                        print("Unhandled avocado classification: '\(lowercasedIdentifier)'. Displaying as 'Unclassified'.")
                        categoryName = "Avocado (Unclassified)"
                        shortDesc = "Model output: '\(lowercasedIdentifier)'. This state is not specifically handled."
                        detailed = "The model classified this avocado as '\(lowercasedIdentifier)' with \(String(format: "%.2f", confidence * 100))% confidence. This specific category isn't mapped to detailed information in the app."
                        resultImageName = "questionmark.square.dashed"
                    }
                }
                // --- END MOCK DATA INTERPRETATION ---

                self?.scanResult = ScannedFoodResult(
                    foodName: foodItem.name,
                    categoryName: categoryName,
                    shortDescription: shortDesc,
                    detailedInfo: detailed,
                    imageName: resultImageName
                )
            }
        }

        let handler = VNImageRequestHandler(ciImage: ciImage, options: [:])
        do {
            try handler.perform([request])
        } catch {
            DispatchQueue.main.async {
                self.isLoading = false
                print("Failed to perform classification: \(error.localizedDescription)")
                self.errorMessage = "Failed to perform classification: \(error.localizedDescription)"
                 self.scanResult = ScannedFoodResult(
                    foodName: foodItem.name,
                    categoryName: "Processing Error",
                    shortDescription: "An error occurred while processing the image.",
                    detailedInfo: "The image could not be processed by the classification model. Details: \(error.localizedDescription)",
                    imageName: "xmark.octagon.fill"
                )
            }
        }
    }
    
    func reset() {
        self.scanResult = nil
        self.currentModelName = nil
        self.visionModel = nil
        self.isLoading = false
        self.errorMessage = nil
    }
}


