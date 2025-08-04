// CameraPreview.swift
import SwiftUI
import AVFoundation

/// A SwiftUI-compatible view that displays a live camera feed using AVFoundation.
struct CameraPreview: UIViewRepresentable {

    /// Simple wrapping UIView subclass whose default CALayer is AVCaptureVideoPreviewLayer
    class PreviewView: UIView {
        override class var layerClass: AnyClass {
            AVCaptureVideoPreviewLayer.self
        }

        var videoPreviewLayer: AVCaptureVideoPreviewLayer {
            layer as! AVCaptureVideoPreviewLayer
        }

        var session: AVCaptureSession? {
            get { videoPreviewLayer.session }
            set { videoPreviewLayer.session = newValue }
        }
    }

    let session: AVCaptureSession

    func makeUIView(context: Context) -> PreviewView {
        let view = PreviewView()
        view.backgroundColor = .black
        view.videoPreviewLayer.session = session
        view.videoPreviewLayer.videoGravity = .resizeAspectFill
        return view
    }

    func updateUIView(_ uiView: PreviewView, context: Context) {
        // No dynamic updates needed in typical usage
    }
}
