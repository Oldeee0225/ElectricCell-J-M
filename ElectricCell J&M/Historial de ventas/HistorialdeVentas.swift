import SwiftUI
import SwiftData

struct HistorialVentasView: View {
    @EnvironmentObject var session: UserSession
    @Environment(\.modelContext) private var context
    
    @Query(sort: \ResumenVentasDelDia.fecha, order: .reverse) private var resumenes: [ResumenVentasDelDia]
    
    var resumenesDelUsuario: [ResumenVentasDelDia] {
        resumenes.filter { $0.username == session.currentUser?.username }
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(resumenesDelUsuario) { resumen in
                    NavigationLink {
                        DetallesVentasDelDiaView(
                            fecha: resumen.fecha,
                            username: resumen.username
                        )
                        .environmentObject(session)
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(resumen.fecha.formatted(date: .long, time: .omitted))
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            Text(String(format: "Total: %.2f USD", resumen.montoTotal))
                                .foregroundColor(.green)
                                .font(.headline)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Historial de Ventas")
        }
    }
}
