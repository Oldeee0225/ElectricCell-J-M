import SwiftUI
import SwiftData
import Charts

struct ProfileScreen: View {
    @EnvironmentObject var session: UserSession

    @Query var ventas: [Venta]

    var ventasPorDia: [Date: Double] {
        var resultado: [Date: Double] = [:]
        let calendar = Calendar.current

        for venta in ventas where venta.username == session.currentUser?.username {
            let dia = calendar.startOfDay(for: venta.fecha)
            resultado[dia, default: 0] += venta.totalPrice
        }

        return resultado
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {

                    
                    VStack(spacing: 8) {
                        if let data = session.currentUser?.photoData, let uiImage = UIImage(data: data) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 80, height: 80)
                                .clipShape(Circle())
                                .shadow(radius: 4)
                        } else {
                            Image(systemName: "person.crop.circle.fill")
                                .resizable()
                                .frame(width: 80, height: 80)
                                .foregroundColor(.white)
                        }

                        Text(session.currentUser?.username ?? "Usuario")
                            .font(.title)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)

                        Text(session.currentUser?.email ?? "correo@ejemplo.com")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.subheadline)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(LinearGradient(gradient: Gradient(colors: [Color.indigo, Color.cyan]),
                                               startPoint: .topLeading,
                                               endPoint: .bottomTrailing))
                    .cornerRadius(20)
                    .padding(.horizontal)

                    //Navegaciones tipo Apple Settings
                    VStack(spacing: 1) {
                        
                        NavigationLink(destination: PersonalInformation()) {
                            settingsRow(icon: "person.fill", color: .blue, title: "Información Personal")
                        }
                        NavigationLink(destination: HistorialVentasView()) {
                            settingsRow(icon: "cart.fill", color: .green, title: "Historial de ventas")
                        }
                        NavigationLink(destination:
                                        Remiders()) {
                            settingsRow(icon: "bell.fill", color: .orange, title: "Recordatorios")
                        }
                        NavigationLink(destination: ReparacionesProfile()) {
                            settingsRow(icon: "wrench.and.screwdriver.fill", color: .green, title: "Reparaciones")
                        }
                    }
                    .background(Color(.systemBackground))
                    .cornerRadius(15)
                    .shadow(radius: 2)
                    .padding(.horizontal)

                    // Ventas
                    VStack(alignment: .leading) {
                        Text("Resumen de ventas")
                            .font(.headline)
                            .padding(.leading)
                            .foregroundColor(.primary)

                        Chart {
                            ForEach(ventasPorDia.sorted(by: { $0.key < $1.key }), id: \.key) { (fecha, total) in
                                BarMark(
                                    x: .value("Date", fecha, unit: .day),
                                    y: .value("Total", total)
                                )
                            }
                        }
                        .frame(height: 200)
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(15)
                        .shadow(radius: 2)
                        .padding(.horizontal)
                    }

                    Spacer(minLength: 30)
                }
                .padding(.top)
            }
            .navigationTitle("Perfil")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    
    func settingsRow(icon: String, color: Color, title: String) -> some View {
        HStack {
            Circle()
                .fill(color)
                .frame(width: 30, height: 30)
                .overlay(
                    Image(systemName: icon)
                        .foregroundColor(.white)
                )

            Text(title)
                .foregroundColor(.primary)
                .padding(.leading, 8)

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
    }
}

struct ProfileScreen_Previews: PreviewProvider {
    static var previews: some View {
        ProfileScreen()
            .modelContainer(for: User.self)
            .environmentObject(UserSession())
            .environmentObject(Usercom())
    }
}
