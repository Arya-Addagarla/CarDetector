import SwiftUI

struct ContentView: View {
    @State private var showCamera = false
    @State private var capturedImage: UIImage? = nil
    @State private var carDescription: String = ""
    let detector = ObjectDetector()

    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)

            VStack(spacing: 24) {
                Text("🤖 This is an AI‑powered car detector\nThis model accesses the camera to identify cars in photos.")
                    .font(.title2)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)

                Button(action: { showCamera = true }) {
                    Text("📸 Open Camera")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.gray.opacity(0.8))
                        .cornerRadius(12)
                }
                .padding(.horizontal, 32)

                if let image = capturedImage {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 260)
                        .cornerRadius(10)
                        .padding(.horizontal)

                    Text(carDescription)
                        .foregroundColor(.green)
                        .font(.body.bold())
                        .padding(.horizontal)
                }

                Spacer()
            }
        }
        .fullScreenCover(isPresented: $showCamera) {
            CameraFullScreenCover(isPresented: $showCamera) { photo in
                showCamera = false
                capturedImage = photo
                carDescription = detector.detectCarInfo(from: photo)
            }
            .interactiveDismissDisabled(true)
        }
    }
}
