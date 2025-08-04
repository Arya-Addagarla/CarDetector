import SwiftUI
import AVFoundation
import UIKit

struct CameraFullScreenCover: View {
    @Binding var isPresented: Bool
    var onCapture: (UIImage) -> Void

    var body: some View {
        ZStack {
            _CameraPicker(isPresented: $isPresented, onImageCaptured: onCapture)

            VStack {
                HStack {
                    Spacer()
                    Button(action: { isPresented = false }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.largeTitle)
                            .foregroundColor(.white.opacity(0.8))
                            .padding()
                    }
                }
                Spacer()
            }
        }
        .background(Color.black)
        .edgesIgnoringSafeArea(.all)
    }
}
