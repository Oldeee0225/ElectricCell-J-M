import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var session: UserSession
    
    let items: [DashboardItem] = [
        DashboardItem(title: "Inventario", imageName: "shippingbox.fill", color: .blue, destination: AnyView(CelularesScreen())),
        DashboardItem(title: "Ventas", imageName: "cart.fill", color: .green, destination: AnyView(SalesScreen())),
        DashboardItem(title: "Notas", imageName: "note.text", color: .orange, destination: AnyView(NotesScreen())),
        DashboardItem(title: "Perfil", imageName: "person.crop.rectangle", color: .yellow, destination: AnyView(ProfileScreen())),
        DashboardItem(title: "Celulares", imageName: "iphone", color: .green, destination: AnyView(PhoneFinderView())),
        DashboardItem(title: "Reparaciones", imageName: "wrench.and.screwdriver.fill", color: .red, destination: AnyView(ReparacionesViewSelect())),
    ]

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                
                LinearGradient(gradient: Gradient(colors: [Color.indigo, Color.cyan, Color.green]),
                               startPoint: .topLeading,
                               endPoint: .bottomTrailing)
                .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Spacer(minLength: 60)

                    // Header
                    VStack(spacing: 8) {
                        Image(.iconapp)
                            .resizable()
                            .frame(width: 150, height: 150)
                            .padding()

                        Text("Electric Cells")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .shadow(radius: 5)
                        
                        Text("J&M")
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .shadow(radius: 5)

                        Text("Bienvenido, \(session.currentUser?.username ?? "User")")
                            .font(.title2)
                            .foregroundColor(.white.opacity(0.8))
                    }

                    
                    LazyVGrid(columns: columns, spacing: 20) {
                        ForEach(items, id: \.title) { item in
                            NavigationLink(destination: item.destination) {
                                VStack(spacing: 10) {
                                    Image(systemName: item.imageName)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 40, height: 40)
                                        .foregroundColor(item.color)

                                    Text(item.title)
                                        .font(.headline)
                                        .foregroundColor(.white)
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.black.opacity(0.2))
                                .cornerRadius(16)
                                .shadow(radius: 5)
                            }
                        }
                    }
                    .padding(.horizontal, 20)

                   

                    VStack(spacing: 4) {
                        Image(.log)
                            .resizable()
                            .frame(width: 120, height: 120)
                            .padding()
                    }

                    Spacer(minLength: 30)
                }
                .padding()
            }
            .navigationBarHidden(true)
            .navigationBarBackButtonHidden(true)
        }
    }
}

struct DashboardItem {
    let title: String
    let imageName: String
    let color: Color
    let destination: AnyView
}

struct DashboardView_Previews: PreviewProvider {
    static var previews: some View {
        DashboardView()
            .environmentObject(UserSession())
    }
}

