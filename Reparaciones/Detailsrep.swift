import SwiftUI
import SwiftData

struct ReparacionRealizadaForm: View {
    let reparacion: Reparacion
    @Binding var showSuccess: Bool
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context 
    @State private var solucion = ""

    // Buscar imagen del dispositivo
    private var productItem: ProductItem? {
        LocalProductDatabase.shared.findItem(by: reparacion.marcaModelo)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    // Imagen del dispositivo si existe en DB
                    if let item = productItem, let url = URL(string: item.thumbnail) {
                        AsyncImage(url: url) { img in
                            img.resizable().scaledToFit().cornerRadius(16)
                        } placeholder: {
                            Color.gray.opacity(0.2)
                                .frame(height: 200)
                                .cornerRadius(16)
                        }
                    }

                    // Detalles generales
                    VStack(alignment: .leading, spacing: 8) {
                        Text(reparacion.marcaModelo)
                            .font(.title2.bold())
                            .multilineTextAlignment(.center)

                        Group {
                            HStack {
                                Label("Cliente:", systemImage: "person")
                                Text(reparacion.cliente)
                            }
                            HStack {
                                Label("Teléfono:", systemImage: "phone")
                                Text(reparacion.telefono)
                            }
                            HStack {
                                Label("Daño:", systemImage: "exclamationmark.triangle")
                                Text(reparacion.problema)
                            }
                            if !reparacion.observaciones.isEmpty {
                                HStack(alignment: .top) {
                                    Label("Comentario:", systemImage: "message")
                                    Text(reparacion.observaciones)
                                }
                            }
                            HStack {
                                Label("Fecha:", systemImage: "calendar")
                                Text(reparacion.fechaIngreso.formatted(date: .long, time: .omitted))
                            }
                        }
                        .font(.subheadline)
                    }
                    .padding(.horizontal)

                    Divider()

                    Section(header: Text("Solución aplicada").font(.headline)) {
                        TextEditor(text: $solucion)
                            .frame(height: 120)
                            .overlay(RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.gray.opacity(0.4)))
                            .padding(.horizontal)
                    }

                    Button {
                        reparacion.estado = "Realizadas"
                        try? context.save()
                        showSuccess = true
                        dismiss()
                    } label: {
                        Label("Reparación Realizada", systemImage: "checkmark.seal.fill")
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.green.opacity(0.2))
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    .disabled(solucion.isEmpty)
                }
                .padding(.top)
            }
            .navigationTitle("Detalle Reparación")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
            }
            .alert("✅ Reparación completada", isPresented: $showSuccess) {
                Button("OK", role: .cancel) {}
            }
        }
    }
}
