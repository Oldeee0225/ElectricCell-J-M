import SwiftUI
import CryptoKit
import SwiftData

struct SalesScreen: View {
    @Environment(\.modelContext) private var context
    @EnvironmentObject var session: UserSession

    @Query private var items: [InventoryItem]
    @Query private var ventas: [Venta]
    @Query private var resumenesDelDia: [ResumenVentasDelDia]

    @State private var selectedCategory = "Celulares"
    @State private var selectedItem: InventoryItem?
    @State private var cantidadVendida = ""
    @State private var mensajeStockBajo: String?
    @State private var mensajeError: String?
    @State private var mensajeExito: String?
    @State private var ventasGuardadas = false
    @State private var pedirPasswordParaGuardar = false
    @State private var passwordInput = ""
    @State private var errorPassword = ""
    @State private var mostrarHistorial = false
    @State private var refreshID = UUID()

    let categorias = [
        (icon: "iphone.gen2", label: "Celulares"),
        (icon: "ipad", label: "Tablets"),
        (icon: "iphone.case", label: "Covers"),
        (icon: "iphone.app.switcher", label: "Pantallas"),
        (icon: "airpods.max", label: "Accesorios"),
        (icon: "macbook", label: "Computadoras"),
        (icon: "ellipsis", label: "Otros")
    ]

    let logic = SalesLogic()

    var itemsFiltrados: [InventoryItem] {
        items.filter { $0.category == selectedCategory }
    }

    var totalDelDia: Double {
        ventasDeHoy.reduce(0) { $0 + $1.totalPrice }
    }

    var ventasDeHoy: [Venta] {
        ventas.filter {
            Calendar.current.isDateInToday($0.fecha) &&
            $0.username == session.currentUser?.username &&
            $0.resumenID == nil
        }
    }

    var cantidadValida: Bool {
        if let cantidad = Int(cantidadVendida), cantidad > 0 { return true }
        return false
    }

    var body: some View {
           NavigationStack {
               VStack {
                   formularioDeVenta()
                   botonHistorial()
                   Divider()
                   barraResumenDia()
               }
               .id(refreshID) 
               .navigationTitle("Ventas")
               .background(Color.gray.opacity(0.1))
               .sheet(isPresented: $mostrarHistorial) {
                   HistorialDeVentasSheet()
               }
               .sheet(isPresented: $pedirPasswordParaGuardar) {
                   PasswordVerificationView(
                       isPresented: $pedirPasswordParaGuardar,
                       passwordInput: $passwordInput,
                       errorPassword: $errorPassword,
                       onVerify: {
                           logic.verificarPassword(
                               input: passwordInput,
                               user: session.currentUser,
                               onSuccess: {
                                   logic.guardarResumenVentasDelDia(
                                       ventas: ventasDeHoy,
                                       selectedCategory: selectedCategory,
                                       session: session,
                                       context: context,
                                       onSuccess: {
                                           mensajeError = nil
                                           mensajeExito = "Registro guardado exitosamente."

                                           //Empty
                                           limpiarFormulario()
                                           refreshID = UUID()

                                           DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                               withAnimation {
                                                   mensajeExito = nil
                                               }
                                           }
                                       },
                                       onError: { mensaje in
                                           mensajeError = mensaje
                                       }
                                   )
                                   pedirPasswordParaGuardar = false
                                   errorPassword = ""
                               },
                               onFailure: { mensaje in
                                   errorPassword = mensaje
                               }
                           )
                       }
                   )
               }
           }
       }
    private func limpiarFormulario() {
        selectedItem = nil
        cantidadVendida = ""
        mensajeStockBajo = nil
        mensajeError = nil
        mensajeExito = nil
    }

    

    // MARK: - Subviews divididas

    private func formularioDeVenta() -> some View {
        Form {
            categoriaSection()
            productoSection()
            detallesYVentaSection()
            mensajesSection()
        }
    }

    private func categoriaSection() -> some View {
        Section(header: Text("Categoría de productos")) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(categorias, id: \.label) { item in
                        Button(action: {
                            withAnimation {
                                selectedCategory = item.label
                                selectedItem = nil
                            }
                        }) {
                            VStack(spacing: 4) {
                                Image(systemName: item.icon)
                                    .font(.system(size: 16))
                                    .foregroundColor(selectedCategory == item.label ? .white : .gray)
                                if selectedCategory == item.label {
                                    Text(item.label)
                                        .font(.caption2)
                                        .foregroundColor(.white)
                                }
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(selectedCategory == item.label ? Color.blue : Color(.systemGray5))
                            )
                            .transition(.scale)
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
    }

    private func productoSection() -> some View {
        Section(header: Text("Seleccionar producto")) {
            if itemsFiltrados.isEmpty {
                Text("No hay items para esta categoría")
                    .foregroundColor(.secondary)
            } else {
                Picker("Producto", selection: Binding(
                    get: { selectedItem },
                    set: { newValue in
                        selectedItem = newValue
                        cantidadVendida = ""
                        mensajeError = nil
                        mensajeStockBajo = nil
                        mensajeExito = nil
                    })) {
                        ForEach(itemsFiltrados) { item in
                            Text(item.name).tag(Optional(item))
                        }
                    }
            }
        }
    }

    private func detallesYVentaSection() -> some View {
        Group {
            if let item = selectedItem {
                Section(header: Text("Detalles del producto")) {
                    Text("Stock actual: \(item.quantity)")
                    Text(String(format: "Precio por unidad: %.2f USD", item.price))
                }

                Section(header: Text("Cantidad a vender")) {
                    TextField("Cantidad", text: $cantidadVendida)
                        .keyboardType(.numberPad)
                        .autocapitalization(.none)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                }

                Section {
                    Button("Realizar venta") {
                        logic.realizarVenta(
                            item: item,
                            cantidadVendida: cantidadVendida,
                            selectedCategory: selectedCategory,
                            session: session,
                            context: context,
                            onSuccess: {
                                mensajeError = nil
                                mensajeExito = "Venta realizada con éxito"
                                cantidadVendida = ""
                                selectedItem = nil
                            },
                            onStockWarning: { mensaje in
                                mensajeStockBajo = mensaje
                            },
                            onError: { error in
                                mensajeError = error
                            }
                        )
                    }
                    .disabled(!cantidadValida)
                    .frame(maxWidth: .infinity, alignment: .center)
                }
            }
        }
    }

    private func mensajesSection() -> some View {
        Group {
            if let mensaje = mensajeStockBajo {
                Text("⚠️ \(mensaje)").foregroundColor(.blue)
            }
            if let error = mensajeError {
                Text("❌ \(error)").foregroundColor(.red)
            }
            if let exito = mensajeExito {
                Text("✅ \(exito)").foregroundColor(.green)
            }
        }
    }

    private func botonHistorial() -> some View {
        Button {
            mostrarHistorial = true
        } label: {
            HStack {
                Image(systemName: "clock.arrow.circlepath")
                Text("Historial")
            }
            .padding()
            .background(Color.blue.opacity(0.9))
            .foregroundColor(.white)
            .clipShape(Capsule())
            .shadow(radius: 3)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
        .padding()
    }

    private func barraResumenDia() -> some View {
        HStack {
            Button("Guardar registro del día") {
                pedirPasswordParaGuardar = true
                passwordInput = ""
                errorPassword = ""
            }
            .disabled(ventasDeHoy.isEmpty)
            .padding(.leading)

            Spacer()

            Text(String(format: "Total: %.2f USD", totalDelDia))
                .foregroundColor(.green)
                .font(.headline)
                .padding(.trailing)
        }
        .padding(.bottom)
    }
}



struct SalesScreen_Previews: PreviewProvider {
    static var previews: some View {
        SalesScreen()
            .modelContainer(for: [Venta.self, InventoryItem.self, ResumenVentasDelDia.self])
            .environmentObject(UserSession())
    }
}
