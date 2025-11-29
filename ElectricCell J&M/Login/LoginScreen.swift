import SwiftUI
import CryptoKit
import SwiftData

struct LoginScreen: View {
    @Environment(\.modelContext) private var context
    @EnvironmentObject var session: UserSession
    @EnvironmentObject var usercom: Usercom
    
    @State private var username = ""
    @State private var password = ""
    @State private var loginErrorMessage = ""
    @State private var isLoggedIn = false

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(gradient: Gradient(colors: [Color.black, Color.cyan, Color.black]),
                               startPoint: .topLeading,
                               endPoint: .bottomTrailing)
                .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Spacer()
                    
                    Image(systemName: "cart.fill")
                        .resizable().scaledToFit().frame(width: 80, height: 80)
                        .foregroundColor(.white).shadow(radius: 10).padding(.bottom, 20)
                    
                    Text("Electric Cell").font(.largeTitle).bold()
                        .foregroundColor(.white).shadow(radius: 5)
                    Text("JC&M").font(.footnote).bold()
                        .foregroundColor(.white).shadow(radius: 5)
                    
                    VStack(spacing: 15) {
                        TextField("Usuario", text: $username)
                            .padding().background(Color.black.opacity(0.3))
                            .cornerRadius(10).autocapitalization(.none)
                            .disableAutocorrection(true).foregroundColor(.white)
                            .shadow(radius: 5)
                        
                        SecureField("Contraseña", text: $password)
                            .padding().background(Color.black.opacity(0.3))
                            .cornerRadius(10).autocapitalization(.none)
                            .disableAutocorrection(true).foregroundColor(.white)
                            .shadow(radius: 5)
                        
                        Button("Iniciar") {
                            login()
                        }
                        .font(.headline).frame(maxWidth: 250).padding()
                        .background(LinearGradient(colors: [.cyan, .indigo],
                                                   startPoint: .leading, endPoint: .trailing))
                        .foregroundColor(.white).cornerRadius(10).shadow(radius: 10)
                        
                        if !loginErrorMessage.isEmpty {
                            Text(loginErrorMessage)
                                .foregroundColor(.cyan)
                                .padding(.horizontal, 40)
                                .shadow(radius: 5)
                        }
                    }
                    .padding(.horizontal, 40) 
                    
                    Spacer()
                    
                    NavigationLink("Registrate!", destination:
                        RegisterScreen(onRegister: handleRegister)
                    )
                    .font(.body).bold()
                    .padding()
                    .background(Color.black.opacity(0.3))
                    .cornerRadius(10)
                    .foregroundColor(.cyan)
                    .shadow(radius: 5)
                    
                    Spacer()
                }
            }
            .navigationDestination(isPresented: $isLoggedIn) {
                DashboardView()
                    .navigationBarBackButtonHidden(true)
                    .environmentObject(session)
            }
        }
    }

    // MARK: - Funciones

    private func login() {
        loginErrorMessage = ""
        guard !username.isEmpty, !password.isEmpty else {
            loginErrorMessage = "Campos requeridos."
            return
        }
        
        let uname = username
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()
        let pwd = password.trimmingCharacters(in: .whitespacesAndNewlines)
        let hashed = SHA256.hash(data: Data(pwd.utf8))
            .compactMap { String(format: "%02x", $0) }
            .joined()
        
        let desc = FetchDescriptor<User>(predicate: #Predicate {
            $0.username == uname && $0.hashedPassword == hashed
        })
        
        do {
            if let found = try context.fetch(desc).first {
                session.login(user: found)
                isLoggedIn = true
            } else {
                loginErrorMessage = "Usuario o contraseña incorrectos."
            }
        } catch {
            loginErrorMessage = "Login failed: \(error.localizedDescription)"
        }
    }
    
    private func handleRegister(_ newUser: User) {
        username = newUser.username
        password = ""
        session.login(user: newUser)
    }

    struct LoginScreen_Previews: PreviewProvider {
        static var previews: some View {
            LoginScreen()
                .modelContainer(for: User.self)
                .environmentObject(UserSession())
                .environmentObject(Usercom())
        }
    }
}
