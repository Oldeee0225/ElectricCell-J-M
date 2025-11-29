import SwiftUI
import Lottie

struct FirstScreen: View {
    @State private var showSplash = true
    @State private var progress: CGFloat = 0.0
    @State private var showGetStarted = false
    @State private var navigateToLogin = false
    @State private var animateGradient = false

    var body: some View {
        ZStack {
            if showSplash {
                            ZStack {
                                Color.black.ignoresSafeArea()

                                LottieView(filename: "logoTech", loopMode: .loop)
                                    .frame(width: 300, height: 300)
                                    .scaleEffect(showSplash ? 1.0 : 0.8)
                                    .opacity(showSplash ? 1 : 0)
                                    .animation(.easeOut(duration: 1.0), value: showSplash)
                            }
                            .transition(.opacity)
                            .onAppear {
                                DispatchQueue.main.asyncAfter(deadline: .now() + 2.9) {
                                    withAnimation {
                                        showSplash = false
                                    }
                                }
                            }
            } else {
                NavigationView {
                    ZStack {
                        // Fondo con animación de gradiente
                        Color.white
                            .edgesIgnoringSafeArea(.all)
                            .onAppear {
                                withAnimation(.linear(duration: 6).repeatForever(autoreverses: true)) {
                                    animateGradient.toggle()
                                }
                            }

                        VStack(spacing: 30) {
                            Spacer()

                            // Logo
                            Image(.logito)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 250, height: 250)
                                .shadow(color: .black.opacity(0.25), radius: 10, x: 0, y: 5)

                            Spacer()

                            // Barra de progreso
                            if !showGetStarted {
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.black.opacity(0.3))
                                        .frame(height: 12)

                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.white)
                                        .frame(
                                            width: progress * (UIScreen.main.bounds.width - 80),
                                            height: 12
                                        )
                                }
                                .padding(.horizontal, 40)
                                .task {
                                    progress = 0
                                    withAnimation(.easeInOut(duration: 1.0)) {
                                        progress = 1.0
                                    }

                                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                                        showGetStarted = true
                                    }
                                }
                            }

                            
                            Button(action: {
                                if showGetStarted {
                                    navigateToLogin = true
                                }
                            }) {
                                Text("Iniciar")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(LinearGradient(
                                                colors: [Color.blue, Color.purple],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            ))
                                            .shadow(color: .black.opacity(0.3), radius: 6, x: 0, y: 4)
                                    )
                            }
                            .padding(.horizontal, 40)
                            .disabled(!showGetStarted)

                            Spacer()

                            // Navegación a Login
                            NavigationLink(
                                destination: LoginScreen()
                                    .navigationBarBackButtonHidden(true),
                                isActive: $navigateToLogin
                            ) {
                                EmptyView()
                            }
                        }
                        .padding()
                    }
                    .navigationBarHidden(true)
                }
            }
        }
    }
}



#Preview {
    FirstScreen()
}
