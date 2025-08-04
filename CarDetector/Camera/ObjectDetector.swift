import SwiftUI
import Vision
import CoreML
import UIKit

struct DetectionResult: Identifiable {
    let id = UUID()
    let rect: CGRect
    let label: String
    let score: CGFloat
}

class ObjectDetector: NSObject, ObservableObject {
    private var vnRequest: VNCoreMLRequest?
    private var visionModel: VNCoreMLModel?
    private let confidenceThreshold: VNConfidence = 0.5

    override init() {
        super.init()
        configure(modelName: "MobileNetV2_SSDLite")
    }

    func configure(modelName: String) {
        guard let url = Bundle.main.url(forResource: modelName, withExtension: "mlmodelc"),
              let coreMLModel = try? MLModel(contentsOf: url),
              let vModel = try? VNCoreMLModel(for: coreMLModel)
        else {
            fatalError("Cannot load model \(modelName)")
        }
        visionModel = vModel
        vnRequest = VNCoreMLRequest(model: vModel) { [weak self] request, _ in
            self?.handleDetection(request: request)
        }
        vnRequest?.imageCropAndScaleOption = .scaleFill
    }

    private var lastResults: [VNRecognizedObjectObservation] = []

    private func handleDetection(request: VNRequest) {
        guard let obs = request.results as? [VNRecognizedObjectObservation] else { return }
        lastResults = obs
    }

    func detectCarInfo(from uiImage: UIImage) -> String {
        guard let cg = uiImage.cgImage, let req = vnRequest else {
            return "Invalid image or model"
        }
        let handler = VNImageRequestHandler(cgImage: cg, options: [:])
        do {
            try handler.perform([req])
        } catch {
            print("Detection failed:", error)
        }

        if let carObs = lastResults.first(where: { $0.labels.first?.identifier.lowercased() == "car" && $0.confidence >= confidenceThreshold }) {
            let percent = Int(carObs.confidence * 100)
            return "Car – confidence \(percent)%"
        } else {
            return "No car detected"
        }
    }
}
