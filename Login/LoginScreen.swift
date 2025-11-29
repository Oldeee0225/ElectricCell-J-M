import SwiftUI
import CryptoKit
import SwiftData
import LocalAuthentication

struct LoginScreen: View {
    @Environment(\.modelContext) private var context
    @EnvironmentObject var session: UserSession
    @EnvironmentObject var usercom: Usercom

    @State private var username = ""
    @State private var password = ""
    @State private var loginErrorMessage = ""
    @State private var isLoggedIn = false
    @State private var askUseBiometrics = false

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(gradient: Gradient(colors: [.indigo, .cyan, .purple]),
                               startPoint: .top, endPoint: .bottom)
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
                        TextField("Username", text: $username)
                            .padding().background(Color.black.opacity(0.3))
                            .cornerRadius(10).autocapitalization(.none)
                            .disableAutocorrection(true).foregroundColor(.white)
                            .shadow(radius: 5)

                        SecureField("Password", text: $password)
                            .padding().background(Color.black.opacity(0.3))
                            .cornerRadius(10).autocapitalization(.none)
                            .disableAutocorrection(true).foregroundColor(.white)
                            .shadow(radius: 5)

                        HstackWithLink()
                    }
                    .padding(.horizontal, 40)

                    Button("Login") {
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

                    Spacer()

                    NavigationLink("Sign up now!", destination:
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
            .onAppear(perform: attemptBiometrics)
            .alert("¿Usar Face ID?", isPresented: $askUseBiometrics) {
                Button("Sí") { enableBiometrics() }
                Button("No", role: .cancel) {}
            } message: {
                Text("¿Quieres activar Face ID?")
            }
        }
    }

    // MARK: - Funciones

    private func login() {
        loginErrorMessage = ""
        guard !username.isEmpty, !password.isEmpty else {
            loginErrorMessage = "All fields are required."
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
                loginErrorMessage = "Invalid credentials."
            }
        } catch {
            loginErrorMessage = "Login failed: \(error.localizedDescription)"
        }
    }

    private func enableBiometrics() {
        guard let u = session.currentUser else { return }
        u.useBiometrics = true
        try? context.save()
    }

    private func attemptBiometrics() {
        guard let u = session.currentUser, u.useBiometrics else { return }
        let ctx = LAContext()
        var error: NSError?
        guard ctx.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error) else { return }
        ctx.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: "Iniciar sesión") { success, _ in
            if success {
                DispatchQueue.main.async {
                    session.login(user: u)
                    isLoggedIn = true
                }
            }
        }
    }

    private func handleRegister(_ newUser: User) {
        username = newUser.username
        askUseBiometrics = true
    }
}

struct HstackWithLink: View {
    var body: some View {
        HStack {
            Spacer()
            Button("Forget password?") {
                // Recuperar contraseña
            }
            .font(.body).bold()
            .foregroundColor(.white).shadow(radius: 5)
        }
    }
}

struct LoginScreen_Previews: PreviewProvider {
    static var previews: some View {
        LoginScreen()
            .modelContainer(for: User.self)
            .environmentObject(UserSession())
            .environmentObject(Usercom())
    }
}
