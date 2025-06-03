//
//  CameraViewController.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import Foundation
import AVFoundation
import UIKit
import SwiftUICore


class CameraViewController: UIViewController {
    var captureSession: AVCaptureSession?
    var previewLayer: AVCaptureVideoPreviewLayer?
    var photoOutput: AVCapturePhotoOutput?
    weak var coordinator: CameraView.Coordinator?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        // Attempt to set up session if permission already granted
        if AVCaptureDevice.authorizationStatus(for: .video) == .authorized {
            setupCaptureSession()
        }
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        previewLayer?.frame = view.bounds
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if captureSession?.isRunning == false && AVCaptureDevice.authorizationStatus(for: .video) == .authorized {
            DispatchQueue.global(qos: .userInitiated).async { [weak self] in
                self?.captureSession?.startRunning()
            }
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if captureSession?.isRunning == true {
             DispatchQueue.global(qos: .userInitiated).async { [weak self] in
                self?.captureSession?.stopRunning()
            }
        }
    }

    func setupCaptureSession() {
        // Ensure this isn't called multiple times if already set up
        guard captureSession == nil else {
            // If session exists, ensure it's running if it's supposed to be
            if captureSession?.isRunning == false {
                DispatchQueue.global(qos: .userInitiated).async { [weak self] in self?.captureSession?.startRunning() }
            }
            return
        }

        captureSession = AVCaptureSession()
        captureSession?.sessionPreset = .photo

        guard let backCamera = AVCaptureDevice.default(for: .video) else {
            print("Unable to access back camera!")
            DispatchQueue.main.async {
                self.coordinator?.parent.classifier.errorMessage = "Unable to access camera."
            }
            return
        }

        do {
            let input = try AVCaptureDeviceInput(device: backCamera)
            photoOutput = AVCapturePhotoOutput()

            if captureSession!.canAddInput(input) && captureSession!.canAddOutput(photoOutput!) {
                captureSession!.addInput(input)
                captureSession!.addOutput(photoOutput!)
                setupLivePreview() // Call this only after adding inputs/outputs
            } else {
                print("Could not add input or output to capture session.")
                DispatchQueue.main.async {
                     self.coordinator?.parent.classifier.errorMessage = "Failed to setup camera components."
                }
                return // Return early if setup fails
            }
        } catch {
            print("Error setting up camera input: \(error.localizedDescription)")
             DispatchQueue.main.async {
                self.coordinator?.parent.classifier.errorMessage = "Error initializing camera: \(error.localizedDescription)"
            }
            return // Return early on error
        }
        
        // Start the session after successful setup
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            self?.captureSession?.startRunning()
        }
    }

    func setupLivePreview() {
        guard let session = captureSession, previewLayer == nil else { return } // Ensure preview isn't added multiple times
        
        previewLayer = AVCaptureVideoPreviewLayer(session: session)
        previewLayer?.videoGravity = .resizeAspectFill
        // Ensure orientation is correct, especially if device orientation changes are not handled elsewhere
        previewLayer?.connection?.videoOrientation = .portrait
        
        DispatchQueue.main.async {
            if let currentPreviewLayer = self.previewLayer {
                 self.view.layer.addSublayer(currentPreviewLayer)
                 currentPreviewLayer.frame = self.view.bounds
            }
        }
    }
}

// MARK: - Placeholder SF Symbols
extension Image {
    // static let bananaFill = Image("banana.fill", bundle: nil)
    // static let avocadoFill = Image("avocado.fill", bundle: nil)
}


