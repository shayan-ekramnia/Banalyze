
# Banalyze - Food Identification App (iOS)

Banalyze is an iOS application designed to help users identify various fruits and foods, determine their state (e.g., ripeness), and access related information such as nutritional value and health benefits. Users can select a food type, scan it using the device's camera, and receive an analysis based on pre-trained machine learning models.

## Features

* **Splash Screen:** An initial screen displaying the app logo and title.
* **Food Selection:** A home page with a list of supported food items (e.g., Banana, Avocado) presented as interactive cards.
* **Camera Scanning:** A dedicated scan page that activates the camera for food identification.
    * Utilizes custom Core ML (`.mlmodel`) image classification models for each food type.
    * Manual scan trigger: Users tap a "Scan Now" button to capture and analyze an image.
* **Results Display:**
    * Immediate feedback on the scan page showing the identified food category (e.g., "Ripe Banana"), a brief description, and an image.
    * A "More Info" button to access detailed information.
* **Detailed Information Page:** A separate page displaying comprehensive details about the scanned food's category, including nutritional facts, health benefits, and usage tips.
* **Navigation:**
    * Bottom tab bar for main app sections (Home, Settings).
    * Back button functionality for intuitive navigation.
* **Settings Page:** Basic app information and support links.

## Technology Stack

* **Platform:** iOS
* **Language:** Swift
* **UI Framework:** SwiftUI
* **Machine Learning:** Core ML (using custom `.mlmodel` files trained with Create ML)
* **Camera Integration:** AVFoundation

## Project Structure

The project is organized into several key components:

* **`BanalyzeApp.swift`**: Main application entry point.
* **Data Models (`FoodItem.swift`, `ScannedFoodResult.swift`)**: Structs defining the data structures for food items and scan results.
* **ViewModels (`ImageClassifier.swift`)**: Handles the Core ML model loading, image processing, and classification logic.
* **Views:**
    * `SplashScreenView.swift`: The initial launch screen.
    * `MainTabView.swift`: Manages the main tab-based navigation (Home, Settings).
    * `HomePageView.swift`: Displays selectable food item cards.
    * `FoodItemCard.swift`: Individual card view for each food item.
    * `ScanPageView.swift`: Contains the camera view, scan button, and result summary.
    * `ScanResultBox.swift`: Displays the summarized scan result on the `ScanPageView`.
    * `InitialScanPromptBox.swift`: Prompt shown before a scan.
    * `MoreInfoPageView.swift`: Shows detailed information about the scanned food.
    * `CameraView.swift` & `CameraViewController.swift`: Handles camera integration using `UIViewControllerRepresentable` and AVFoundation.

## Setup and Installation

1.  **Clone the repository (if applicable):**
    ```bash
    git clone [https://github.com/your-username/Banalyze.git](https://github.com/your-username/Banalyze.git)
    cd Banalyze
    ```
2.  **Open in Xcode:** Open the `.xcodeproj` or `.xcworkspace` file in Xcode.
3.  **Add Core ML Models:**
    * Ensure your trained `.mlmodel` files (e.g., `BananaClassifier.mlmodel`, `AvocadoClassifier.mlmodel`) are compiled (resulting in `.mlmodelc` files) and added to your Xcode project.
    * Verify that they are included in the "Copy Bundle Resources" phase of your app's target.
    * Update the `modelName` property in the `FoodItem` struct instances within `MainTabView.swift` to exactly match your model filenames.
4.  **Camera Usage Permission:**
    * Add the `NSCameraUsageDescription` key to your app's `Info.plist` file.
    * Provide a user-facing string explaining why the app needs camera access (e.g., "Banalyze needs access to your camera to scan and identify food items.").
5.  **Build and Run:** Select an iOS simulator or a physical device and run the application from Xcode.

## How to Use

1.  Launch the Banalyze app.
2.  From the Home screen, tap on the food item you wish to scan (e.g., "Banana").
3.  The Scan page will open with a live camera view.
4.  Point your camera at the food item.
5.  Tap the "Scan Now" button.
6.  The app will analyze the image and display the identified category (e.g., "Ripe Banana") and a short description.
7.  Tap the "More Information" button to view detailed nutritional facts and benefits for the identified category.

## Customization

* **Adding New Food Types:**
    1.  Train a new image classification model (`.mlmodel`) for the new food type using Create ML or another tool.
    2.  Add the compiled model to your Xcode project.
    3.  Create a new `FoodItem` instance in the `foodItems` array in `MainTabView.swift`, specifying the name, a suitable SF Symbol or custom image name, and the new model's filename.
    4.  Update `ImageClassifier.swift`:
        * Add a new `else if foodItem.name == "NewFoodName"` block.
        * Within this block, add a `switch` statement for `classificationIdentifier.lowercased()` to handle the specific categories your new model outputs.
        * Provide `categoryName`, `shortDesc`, `detailedInfo`, and `resultImageName` for each category.
* **Updating Model Output Categories:**
    * If your existing models are updated to output new or different category labels, ensure the `switch` statements in `ImageClassifier.swift` are updated to match these new `classificationIdentifier` values.

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

