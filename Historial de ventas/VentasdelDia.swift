import SwiftUI
import SwiftData

struct HistorialDeVentasSheet: View {
    @Environment(\.modelContext) private var context
    @EnvironmentObject var session: UserSession

    @State private var ventasDeHoy: [Venta] = []
    @State private var totalDelDia: Double = 0.0

    let logic = SalesLogic()

    var body: some View {
        NavigationStack {
            VStack(spacing: 8) {
                Text("Historial de Ventas")
                    .font(.headline)
                    .padding(.top)

                Text(Date().formatted(date: .long, time: .omitted))
                    .font(.subheadline)
                    .foregroundColor(.gray)

                List {
                    if ventasDeHoy.isEmpty {
                        Text("No hay ventas hoy")
                            .foregroundColor(.secondary)
                    } else {
                        ForEach(ventasDeHoy) { venta in
                            VentaRowView(venta: venta)
                        }
                    }
                }

                Text(String(format: "Total del día: %.2f USD", totalDelDia))
                    .font(.headline)
                    .foregroundColor(.green)
                    .padding(.vertical)
            }
            .padding(.horizontal)
            .onAppear {
                cargarVentasDeHoy()
            }
        }
    }

    // ✅ ESTA función debe estar FUERA del body
    func cargarVentasDeHoy() {
        guard let username = session.currentUser?.username else { return }

        logic.cargarVentasDeHoy(
            context: context,
            username: username,
            onResult: { ventas in
                ventasDeHoy = ventas
                totalDelDia = ventas.map { $0.totalPrice }.reduce(0, +)
            },
            onError: { error in
                print(error)
            }
        )
    }
}
