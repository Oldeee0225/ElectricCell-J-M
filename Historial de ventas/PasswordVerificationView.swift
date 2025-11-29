import SwiftUI
import LocalAuthentication

struct PasswordVerificationView: View {
    @Binding var isPresented: Bool
    @Binding var passwordInput: String
    @Binding var errorPassword: String

    let onVerify: () -> Void
    @State private var showMessage = false
    @State private var showSuccessAlert = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                VStack(spacing: 8) {
                    Image(systemName: "exclamationmark.shield.fill")
                        .font(.largeTitle)
                        .foregroundColor(.orange)
                    Text("Una vez confirmada la contraseña los datos se guardarán y la lista de ventas del día se borrará.")
                        .multilineTextAlignment(.center)
                        .foregroundColor(.primary)
                        .font(.subheadline)
                }
                .opacity(showMessage ? 1 : 0)
                .animation(.easeIn(duration: 0.5), value: showMessage)
                .onAppear { showMessage = true }

                SecureField("Ingrese su contraseña", text: $passwordInput)
                    .textFieldStyle(.roundedBorder)
                    .padding()

                if !errorPassword.isEmpty {
                    Text(errorPassword)
                        .foregroundColor(.red)
                }

                HStack {
                    Button("Cancelar") {
                        isPresented = false
                    }
                    .foregroundColor(.red)
                    .padding()
                    .frame(maxWidth: .infinity)

                    Button("Verificar") {
                        authenticateBiometricThenVerify()
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
                }
                .padding(.horizontal)
            }
            .navigationTitle("Verificar contraseña")
            .padding()
            .alert("Éxito", isPresented: $showSuccessAlert) {
                Button("OK") {
                    isPresented = false
                }
            } message: {
                Text("Las ventas se han guardado exitosamente")
            }
        }
    }

    // MARK: – Lógica de autenticación biométrica

    private func authenticateBiometricThenVerify() {
        let context = LAContext()
        var error: NSError?

        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            let reason = "Autentícate con Face ID para continuar"
            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, authError in
                DispatchQueue.main.async {
                    if success {
                        // Si se autentica correctamente, verifica la contraseña
                        onVerify()
                        showSuccessAlert = true
                    } else {
                        errorPassword = authError?.localizedDescription ?? "Error en la autenticación."
                    }
                }
            }
        } else {
            // Si no está disponible Face ID, simplemente verificamos
            onVerify()
            showSuccessAlert = true
        }
    }
}
