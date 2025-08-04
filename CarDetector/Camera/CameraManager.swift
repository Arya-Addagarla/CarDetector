import AVFoundation
import AVFoundation


class CameraManager: NSObject, ObservableObject {
    @Published var session = AVCaptureSession()
    var delegate: AVCaptureVideoDataOutputSampleBufferDelegate?

    func start() {
        session.sessionPreset = .medium
        let output = AVCaptureVideoDataOutput()
        output.setSampleBufferDelegate(delegate, queue: DispatchQueue(label: "camera.queue"))
        guard let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .back),
              let input = try? AVCaptureDeviceInput(device: device),
              session.canAddInput(input), session.canAddOutput(output)
        else { return }

        session.addInput(input)
        session.addOutput(output)
        session.startRunning()
    }
}
