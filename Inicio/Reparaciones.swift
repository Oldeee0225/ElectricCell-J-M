import SwiftUI

struct ReparacionesViewSelect: View {
    @EnvironmentObject var session: UserSession

    let items: [ReparacionesItem] = [
        ReparacionesItem(
            title: "Ingreso",
            imageName: "pencil.and.list.clipboard",
            color: .blue,
            destination: AnyView(FormulariodeIngreso())
        ),
        ReparacionesItem(
            title: "Reparaciones",
            imageName: "wrench.adjustable",
            color: .green,
            destination: AnyView(DispositivosparaReparar())
        )
    ]

    let columns = [
        GridItem(.flexible(), spacing: 20),
        GridItem(.flexible(), spacing: 20)
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [Color.indigo, Color.cyan]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 20) {
                    Spacer(minLength: 60)

                    Text("Reparaciones")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .shadow(radius: 5)

                    LazyVGrid(columns: columns, spacing: 20) {
                        ForEach(items, id: \.title) { item in
                            NavigationLink(destination: item.destination) {
                                VStack(spacing: 12) {
                                    Image(systemName: item.imageName)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 40, height: 40)
                                        .foregroundColor(item.color)

                                    Text(item.title)
                                        .font(.headline)
                                        .multilineTextAlignment(.center)
                                        .foregroundColor(.white)
                                }
                                .frame(maxWidth: .infinity, minHeight: 100)
                                .padding()
                                .background(Color.black.opacity(0.25))
                                .cornerRadius(16)
                                .shadow(color: .black.opacity(0.3), radius: 4, x: 0, y: 2)
                            }
                        }
                    }
                    .padding(.horizontal, 20)

                    Spacer()

                    Image(.log)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120, height: 120)
                        .padding(.bottom, 10)

                    Spacer(minLength: 30)
                }
                .padding()
            }
            .navigationTitle("Reparaciones")
            .navigationBarBackButtonHidden(false)
        }
    }
}

struct ReparacionesItem {
    let title: String
    let imageName: String
    let color: Color
    let destination: AnyView
}

#Preview {
    ReparacionesViewSelect()
        .environmentObject(UserSession())
}
