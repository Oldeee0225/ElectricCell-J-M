import SwiftUI

struct VentaRowView: View {
    let venta: Venta

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(venta.itemName)
                    .font(.headline)
                Text("Cantidad: \(venta.quantitySold)")
                    .font(.subheadline)
                Text("Categoría: \(venta.categoria)")
                    .font(.subheadline)
                Text("Vendido por: \(venta.username)")
                    .font(.subheadline)
            }
            Spacer()
            VStack(alignment: .trailing) {
                Text("$\(venta.totalPrice, specifier: "%.2f")")
                    .bold()
                Text(venta.fecha, style: .date)
                    .font(.caption2)
            }
        }
        .padding(.vertical, 4)
    }
}
