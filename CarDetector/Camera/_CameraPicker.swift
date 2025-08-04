import SwiftUI
import UIKit

struct _CameraPicker: UIViewControllerRepresentable {
    @Binding var isPresented: Bool
    var onImageCaptured: (UIImage) -> Void

    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        @Binding var isPresented: Bool
        var onImageCaptured: (UIImage) -> Void

        init(isPresented: Binding<Bool>, onImageCaptured: @escaping (UIImage) -> Void) {
            _isPresented = isPresented
            self.onImageCaptured = onImageCaptured
        }

        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            isPresented = false
        }

        func imagePickerController(_ picker: UIImagePickerController,
                                   didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
            defer { isPresented = false }
            if let uiImage = info[.originalImage] as? UIImage {
                onImageCaptured(uiImage)
            }
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(isPresented: $isPresented, onImageCaptured: onImageCaptured)
    }

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.cameraCaptureMode = .photo
        picker.modalPresentationStyle = .fullScreen
        picker.showsCameraControls = true
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) { }
}
