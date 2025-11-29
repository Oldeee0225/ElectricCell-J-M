import SwiftUI
import SwiftData
import LocalAuthentication

struct PersonalInformation: View {
    @Query private var users: [User]
    @Query private var ventas: [Venta]
    @Environment(\.modelContext) private var modelContext

    @State private var username = ""
    @State private var email = ""
    @State private var password = "••••••••"
    @State private var showPassword = false
    @State private var showAuthError = false
    
    @State private var profileImage: Image? = nil
    @State private var uiImage: UIImage? = nil
    @State private var showImagePicker = false

    private var daysUsingApp: Int {
        guard let u = users.first else { return 0 }
        let diff = Calendar.current.dateComponents([.day], from: u.createdAt, to: Date())
        return diff.day ?? 0
    }

    private var totalRegisteredMoney: Double {
        ventas.reduce(0) { $0 + $1.totalPrice }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                ZStack(alignment: .bottomTrailing) {
                    (profileImage ?? Image(systemName: "person.crop.circle.fill"))
                        .resizable()
                        .scaledToFill()
                        .frame(width: 120, height: 120)
                        .clipShape(Circle())
                        .shadow(radius: 4)
                    
                    Button {
                        showImagePicker = true
                    } label: {
                        Image(systemName: "pencil.circle.fill")
                            .font(.title2)
                            .foregroundColor(.white)
                            .background(Circle().fill(Color.blue))
                    }
                    .offset(x: -8, y: -8)
                }
                .padding(.top, 20)

                VStack(spacing: 8) {
                    Text("Días usando la app: \(daysUsingApp)")
                    Text("Total registrado: $\(String(format: "%.2f", totalRegisteredMoney))")
                }
                .font(.subheadline)
                .foregroundColor(.gray)

                Form {
                    Section(header: Text("Usuario")) {
                        HStack {
                            Text("Username")
                            Spacer()
                            Text(username).foregroundColor(.gray)
                        }
                    }
                    Section(header: Text("Correo")) {
                        HStack {
                            Text("Email")
                            Spacer()
                            Text(email).foregroundColor(.gray)
                        }
                    }
                    Section(header: Text("Contraseña")) {
                        HStack {
                            Text("Password")
                            Spacer()
                            if showPassword {
                                Text(password).foregroundColor(.gray)
                            } else {
                                Text("••••••••").foregroundColor(.gray)
                                Button {
                                    authenticateWithFaceID()
                                } label: {
                                    Image(systemName: "faceid")
                                        .foregroundColor(.blue)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Información Personal")
            .onAppear(perform: loadUser)
            .alert("Error", isPresented: $showAuthError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("No se pudo autenticar con Face ID.")
            }
            .sheet(isPresented: $showImagePicker) {
                ImagePicker(sourceType: .photoLibrary, selectedImage: $uiImage)
                    .onChange(of: uiImage) { newImage in
                        if let img = newImage {
                            profileImage = Image(uiImage: img)
                            saveProfileImage(img)
                        }
                    }
            }
        }
    }

    private func loadUser() {
        guard let u = users.first else { return }
        username = u.username
        email = u.email
        if let imgData = u.photoData, let ui = UIImage(data: imgData) {
            profileImage = Image(uiImage: ui)
        }
    }

    private func authenticateWithFaceID() {
        let context = LAContext()
        var error: NSError?
        guard context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error) else {
            showAuthError = true
            return
        }
        context.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: "Autentícate para ver tu contraseña") { success, _ in
            DispatchQueue.main.async {
                if success, let u = users.first {
                    password = u.hashedPassword
                    showPassword = true
                } else {
                    showAuthError = true
                }
            }
        }
    }

    private func saveProfileImage(_ img: UIImage) {
        guard let u = users.first else { return }
        if let data = img.pngData() {
            u.photoData = data
            try? modelContext.save()
        }
    }
}

// MARK: - ImagePicker

struct ImagePicker: UIViewControllerRepresentable {
    let sourceType: UIImagePickerController.SourceType
    @Binding var selectedImage: UIImage?
    @Environment(\.dismiss) private var dismiss

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = sourceType
        picker.allowsEditing = false
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: ImagePicker
        init(_ parent: ImagePicker) { self.parent = parent }

        func imagePickerController(_ picker: UIImagePickerController,
                                   didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let uiImage = info[.originalImage] as? UIImage {
                parent.selectedImage = uiImage
            }
            parent.dismiss()
        }

        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.dismiss()
        }
    }
}

struct PersonalInformation_Previews: PreviewProvider {
    static var previews: some View {
        PersonalInformation()
    }
}
