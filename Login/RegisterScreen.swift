import SwiftUI
import CryptoKit
import SwiftData

struct RegisterScreen: View {
    @Environment(\.modelContext) private var context
    
    @EnvironmentObject var session: UserSession
    @EnvironmentObject var user: Usercom
    
    @State private var username: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var successMessage: String = ""
    @State private var errorMessage: String = ""
    var onRegister: (User) -> Void
    
    var body: some View {
        ZStack {
            
            LinearGradient(gradient: Gradient(colors: [Color.indigo, Color.cyan, Color.green]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Spacer()
                
                Text("Registrate ahora!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Spacer()
                
                VStack(spacing: 15) {
                    
                    Image(systemName: "person.fill.badge.plus")
                        .resizable().scaledToFit().frame(width: 80, height: 80)
                        .foregroundColor(.white).shadow(radius: 10).padding(.bottom, 20)
                    
                    TextField("Usuario", text: $username)
                        .padding()
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(10)
                        .autocapitalization(.none)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                        .foregroundColor(.white)
                    
                    TextField("Email", text: $email)
                        .padding()
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(10)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                        .foregroundColor(.white)
                    
                    SecureField("Contraseña", text: $password)
                        .padding()
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(10)
                        .autocapitalization(.none)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                        .foregroundColor(.white)
                }
                
                Button("Registrate") {
                    register()
                }
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.blue.opacity(0.9))
                .cornerRadius(12)
                .foregroundColor(.white)
                
                Spacer()
                
                VStack(spacing: 4) {
                    Image(.log)
                        .resizable()
                        .frame(width: 120, height: 120)
                        .padding()
                }
                
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                }
                if !successMessage.isEmpty {
                    Text(successMessage)
                        .foregroundColor(.green)
                }
                
                Spacer()
            }
            .padding(.horizontal)
        }
    }
    
    func register() {
        // Validaciones iniciales
        guard !username.isEmpty, !email.isEmpty, !password.isEmpty else {
            errorMessage = "Llena todos los campos."
            successMessage = ""
            return
        }
        
        // Limpieza y generación de contraseña hashed
        let uname = username.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let hashedPass = SHA256.hash(data: Data(password.utf8))
            .compactMap { String(format: "%02x", $0) }
            .joined()
        
        // Crear e insertar el usuario en el contexto
        let newUser = User(username: uname, email: email, hashedPassword: hashedPass)
        context.insert(newUser) // ✅ imprescindible para que se guarde :contentReference[oaicite:4]{index=4}
        
        do {
            try context.save() // Guarda el usuario en la base de datos
            // Actualiza el Usercom para que LoginScreen reciba los datos
            user.username = username
            user.email = email
            user.password = password
            
            session.login(user: newUser) // Inicia sesión en memoria
            successMessage = "¡Registro exitoso!"
            errorMessage = ""
        } catch {
            errorMessage = "Error al registrar: \(error.localizedDescription)"
            successMessage = ""
        }
    }
}

struct RegisterScreen_Previews: PreviewProvider {
    static var previews: some View {
        RegisterScreen(onRegister: { _ in })
            .modelContainer(for: User.self)
            .environmentObject(UserSession())
            .environmentObject(Usercom())
    }
}
