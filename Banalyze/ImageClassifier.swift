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
import UIKit

class ImageClassifier: ObservableObject {

    init() {
        print("ImageClassifier: Runtime init")
    }

    #if DEBUG
    init(mockScanResult: ScannedFoodResult? = nil, mockIsLoading: Bool = false, mockErrorMessage: String? = nil, foodItemNameForMock: String = "Food") {
        print("ImageClassifier: Preview init - isLoading: \(mockIsLoading), error: \(mockErrorMessage != nil), result: \(mockScanResult != nil) for \(foodItemNameForMock)")
        self.scanResult = mockScanResult
        self.isLoading = mockIsLoading
        self.errorMessage = mockErrorMessage
    }
    #endif

    @Published var scanResult: ScannedFoodResult?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private var currentModelName: String?
    private var visionModel: VNCoreMLModel?

    func setup(modelName: String, foodDisplayName: String) {
        self.currentModelName = modelName
        self.scanResult = nil
        self.errorMessage = nil
        self.isLoading = false

        guard let modelURL = Bundle.main.url(forResource: modelName.replacingOccurrences(of: ".mlmodel", with: ""), withExtension: "mlmodelc") else {
            print("Error: Model file not found for \(modelName). Ensure it's compiled and added to the target.")
            self.errorMessage = "Model file '\(modelName)' not found. Please check the project setup."
            return
        }

        do {
            let model = try MLModel(contentsOf: modelURL)
            self.visionModel = try VNCoreMLModel(for: model)
            print("Successfully loaded model: \(modelName)")
        } catch {
            print("Error loading model \(modelName): \(error)")
            self.errorMessage = "Error loading model '\(modelName)': \(error.localizedDescription)"
            self.visionModel = nil
        }
    }

    func classifyImage(_ image: UIImage, foodItem: FoodItem) {
        guard let visionModel = self.visionModel else {
            print("Error: Vision model not loaded for \(currentModelName ?? "unknown model").")
            self.errorMessage = "Classifier not ready for \(foodItem.name)."
            self.scanResult = ScannedFoodResult(
                foodName: foodItem.name,
                categoryName: "Error",
                shortDescription: "Could not perform scan. Model not loaded.",
                detailedInfo: "The image classification model for \(foodItem.name) failed to load. Please ensure the model '\(foodItem.modelName)' is correctly configured in the app.",
                imageName: "exclamationmark.triangle.fill",
                shelfStorageLife: "Storage info unavailable"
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

        let request = VNCoreMLRequest(model: visionModel) { [weak self] request, error in
            DispatchQueue.main.async {
                guard let self = self else { return }

                self.isLoading = false

                if let error = error {
                    print("Error during classification: \(error.localizedDescription)")
                    self.errorMessage = "Classification error: \(error.localizedDescription)"
                    self.scanResult = ScannedFoodResult(
                        foodName: foodItem.name,
                        categoryName: "Scan Failed",
                        shortDescription: "Could not analyze the image.",
                        detailedInfo: "An error occurred during the image classification process: \(error.localizedDescription)",
                        imageName: "xmark.octagon.fill",
                        shelfStorageLife: "Storage info unavailable"
                    )
                    return
                }

                guard let results = request.results as? [VNClassificationObservation], let topResult = results.first else {
                    print("No classification results or invalid result type.")
                    self.errorMessage = "No classification results."
                    self.scanResult = ScannedFoodResult(
                        foodName: foodItem.name,
                        categoryName: "Unknown",
                        shortDescription: "Could not determine the category.",
                        detailedInfo: "The image classification model did not return a recognizable category for the \(foodItem.name).",
                        imageName: "questionmark.circle.fill",
                        shelfStorageLife: "Storage info unavailable"
                    )
                    return
                }

                let classificationIdentifier = topResult.identifier
                let confidence = topResult.confidence

                print("Top classification: '\(classificationIdentifier)' with confidence: \(String(format: "%.2f", confidence * 100))%")

                let categoryName = classificationIdentifier.capitalized
                let shortDesc = "This is a \(classificationIdentifier) \(foodItem.name)."
                let detailed = "Detailed information about \(classificationIdentifier) \(foodItem.name):\n\nNutrition: Placeholder nutrition data.\n\nBenefits: Placeholder benefits data."
                let resultImageName = foodItem.imageName

                let shelfLifeText = shelfStorageLife(for: foodItem.name, ripeness: classificationIdentifier)

                self.scanResult = ScannedFoodResult(
                    foodName: foodItem.name,
                    categoryName: categoryName,
                    shortDescription: shortDesc,
                    detailedInfo: detailed,
                    imageName: resultImageName,
                    shelfStorageLife: shelfLifeText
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
                    imageName: "xmark.octagon.fill",
                    shelfStorageLife: "Storage info unavailable"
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
