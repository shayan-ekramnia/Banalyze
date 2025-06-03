//
//  CameraView.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import Foundation


import SwiftUI
import AVFoundation

struct CameraView: UIViewControllerRepresentable {
    @Binding var capturedImage: UIImage?
    let foodItem: FoodItem
    @ObservedObject var classifier: ImageClassifier
    @Binding var triggerCapture: Bool // Binding to trigger manual capture

    class Coordinator: NSObject, AVCapturePhotoCaptureDelegate {
        var parent: CameraView
        private var isCapturing: Bool = false

        init(_ parent: CameraView) {
            self.parent = parent
            super.init()
        }
        
        func capturePhoto(photoOutput: AVCapturePhotoOutput?) {
            guard let photoOutput = photoOutput, !isCapturing else {
                if isCapturing { print("Capture already in progress.") }
                if photoOutput == nil { print("Photo output not available for capture.") }
                // Reset trigger if we can't capture
                DispatchQueue.main.async { self.parent.triggerCapture = false }
                return
            }
            
            guard !parent.classifier.isLoading else {
                print("Classifier is busy, skipping capture trigger.")
                DispatchQueue.main.async { self.parent.triggerCapture = false }
                return
            }

            isCapturing = true
            // These are now set directly in ScanPageView before triggering capture,
            // but also good to ensure classifier reflects busy state.
            parent.classifier.isLoading = true
            parent.classifier.errorMessage = nil
            parent.classifier.scanResult = nil

            let photoSettings = AVCapturePhotoSettings()
            photoOutput.capturePhoto(with: photoSettings, delegate: self)
        }

        func photoOutput(_ output: AVCapturePhotoOutput, didFinishProcessingPhoto photo: AVCapturePhoto, error: Error?) {
            isCapturing = false

            // It's crucial to reset the trigger on the main thread
            // regardless of success or failure of this specific capture attempt.
            DispatchQueue.main.async {
                 self.parent.triggerCapture = false
            }

            if let error = error {
                print("Error capturing photo: \(error.localizedDescription)")
                DispatchQueue.main.async {
                    self.parent.classifier.errorMessage = "Camera error: \(error.localizedDescription)"
                    self.parent.classifier.isLoading = false
                }
                return
            }

            guard let imageData = photo.fileDataRepresentation(), let image = UIImage(data: imageData) else {
                print("Could not get image data.")
                DispatchQueue.main.async {
                    self.parent.classifier.errorMessage = "Could not process captured image."
                    self.parent.classifier.isLoading = false
                }
                return
            }
            
            DispatchQueue.main.async {
                self.parent.capturedImage = image
                // Classifier will set its own isLoading to false upon completion.
                self.parent.classifier.classifyImage(image, foodItem: self.parent.foodItem)
            }
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIViewController(context: Context) -> CameraViewController {
        let viewController = CameraViewController()
        viewController.coordinator = context.coordinator
        
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            viewController.setupCaptureSession()
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                DispatchQueue.main.async {
                    if granted {
                        viewController.setupCaptureSession()
                         // If permission granted, ensure ScanPageView knows camera is active
                        self.classifier.errorMessage = nil // Clear any previous permission errors
                    } else {
                        print("Camera permission denied by user.")
                        self.classifier.errorMessage = "Camera permission is required. Please enable it in Settings."
                        // self.parent.isCameraActive = false // This needs to be handled in ScanPageView
                    }
                }
            }
        case .denied, .restricted:
            print("Camera permission previously denied or restricted.")
            // Ensure this message is visible to the user by setting it on the classifier
             DispatchQueue.main.async {
                self.classifier.errorMessage = "Camera permission is denied/restricted. Please enable it in Settings."
                // self.parent.isCameraActive = false // This needs to be handled in ScanPageView
            }
        @unknown default:
            fatalError("Unknown camera authorization status.")
        }
        return viewController
    }

    func updateUIViewController(_ uiViewController: CameraViewController, context: Context) {
        if triggerCapture {
            if uiViewController.captureSession?.isRunning == true, let photoOutput = uiViewController.photoOutput {
                 context.coordinator.capturePhoto(photoOutput: photoOutput)
                 // The trigger is reset in the coordinator *after* the capture attempt (success or fail)
            } else {
                print("Camera session not running or photo output unavailable. Cannot trigger capture.")
                DispatchQueue.main.async {
                    self.classifier.errorMessage = "Camera not ready. Please try again."
                    self.triggerCapture = false // Reset trigger if camera isn't ready
                    self.classifier.isLoading = false
                }
            }
        }
    }
    
    static func dismantleUIViewController(_ uiViewController: CameraViewController, coordinator: Coordinator) {
        if uiViewController.captureSession?.isRunning == true {
            uiViewController.captureSession?.stopRunning()
        }
    }
}
