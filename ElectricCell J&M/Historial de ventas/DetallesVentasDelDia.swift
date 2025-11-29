import SwiftUI
import SwiftData

struct DetallesVentasDelDiaView: View {
    let fecha: Date
    let username: String

    @Query private var ventas: [Venta]
    @EnvironmentObject var session: UserSession

    init(fecha: Date, username: String) {
        self.fecha = fecha
        self.username = username

        let calendar = Calendar.current
        let start = calendar.startOfDay(for: fecha)
        let end = calendar.date(byAdding: .day, value: 1, to: start)!

        _ventas = Query(
            filter: #Predicate<Venta> {
                $0.username == username &&
                $0.fecha >= start &&
                $0.fecha < end
            },
            sort: [SortDescriptor(\.fecha)]
        )
    }

    var body: some View {
        List {
            if ventas.isEmpty {
                Text("No hay ventas en esta fecha.")
                    .italic()
                    .foregroundColor(.gray)
                    .padding()
            } else {
                ForEach(ventas) { venta in
                    HStack(alignment: .top, spacing: 12) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(venta.itemName)
                                .font(.headline)

                            HStack {
                                Label("Cantidad:", systemImage: "number")
                                Text("\(venta.quantitySold)")
                            }
                            .font(.subheadline)

                            HStack {
                                Label("Total:", systemImage: "dollarsign.circle")
                                Text(String(format: "%.2f USD", venta.totalPrice))
                                    .foregroundColor(.green)
                            }
                            .font(.subheadline)

                            HStack {
                                Label("Hora:", systemImage: "clock")
                                Text(venta.fecha.formatted(date: .omitted, time: .shortened))
                            }
                            .font(.caption)

                            HStack {
                                Label("Vendedor:", systemImage: "person")
                                Text(venta.username)
                            }
                            .font(.caption)
                        }
                        Spacer()
                    }
                    .padding(.vertical, 6)
                }
            }
        }
        .navigationTitle("Ventas del \(fecha.formatted(date: .long, time: .omitted))")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct DetallesVentasDelDiaView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            DetallesVentasDelDiaView(
                fecha: Date(),
                username: "testuser"
            )
            .environmentObject(UserSession())
        }
    }
}


