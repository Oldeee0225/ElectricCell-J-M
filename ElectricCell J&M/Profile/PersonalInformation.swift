import SwiftUI
import SwiftData

struct PersonalInformation: View {
    @EnvironmentObject var session: UserSession
    @Query private var ventas: [Venta]
    @Environment(\.modelContext) private var modelContext

    @State private var username = ""
    @State private var email = ""
    @State private var password = ""
    
    @State private var profileImage: Image? = nil
    @State private var uiImage: UIImage? = nil
    @State private var showImagePicker = false

    private var daysUsingApp: Int {
        guard let u = session.currentUser else { return 0 }
        let diff = Calendar.current.dateComponents([.day], from: u.createdAt, to: Date())
        return diff.day ?? 0
    }

    private var totalRegisteredMoney: Double {
        ventas.filter { $0.username == session.currentUser?.username }
              .reduce(0) { $0 + $1.totalPrice }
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
                            Text(password).foregroundColor(.gray)
                        }
                    }
                }
            }
            .navigationTitle("Información Personal")
            .onAppear(perform: loadUser)
            .sheet(isPresented: $showImagePicker) {
                ImagePicker(sourceType: .photoLibrary, selectedImage: $uiImage)
            }
            .onChange(of: uiImage) { _ in
                if let img = uiImage {
                    print("🟢 Imagen seleccionada")
                    saveProfileImage(img)
                    uiImage = nil
                }
            }
        }
    }

    private func loadUser() {
        guard let u = session.currentUser else { return }

        username = u.username
        email = u.email
        password = u.rawPassword ?? "No guardada"

        if let data = u.photoData, let ui = UIImage(data: data) {
            print("✅ Imagen cargada correctamente")
            profileImage = Image(uiImage: ui)
        } else {
            print("⚠️ No hay imagen guardada")
        }
    }

    private func saveProfileImage(_ img: UIImage) {
        guard let username = session.currentUser?.username else {
            print("❌ No hay usuario en sesión")
            return
        }

        let descriptor = FetchDescriptor<User>(predicate: #Predicate { $0.username == username })

        do {
            if let userInContext = try modelContext.fetch(descriptor).first {
                if let data = img.pngData() {
                    userInContext.photoData = data
                    try modelContext.save()
                    print("✅ Imagen guardada en SwiftData")

                    //Actualiza el usuario en sesión
                    session.login(user: userInContext)

                    loadUser()
                } else {
                    print("❌ No se pudo convertir la imagen a Data")
                }
            } else {
                print("❌ No se encontró el usuario en el contexto")
            }
        } catch {
            print("❌ Error al guardar imagen: \(error.localizedDescription)")
        }
    }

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
                .environmentObject(UserSession())
        }
    }
}
