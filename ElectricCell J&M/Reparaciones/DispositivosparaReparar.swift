import SwiftUI
import SwiftData

struct DispositivosparaReparar: View {
    @Environment(\.modelContext) private var context
       @Query(filter: #Predicate<Reparacion> { $0.estado == "Pendientes" })
       private var reparaciones: [Reparacion]
       @State private var selectedReparacion: Reparacion?
       @State private var showSuccessAlert = false

    var body: some View {
        NavigationStack {
            List {
                if reparaciones.isEmpty {
                    Text("No hay reparaciones.")
                        .italic()
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    ForEach(reparaciones) { rep in
                        Button {
                            selectedReparacion = rep
                        } label: {
                            HStack(alignment: .top, spacing: 12) {
                                if let item = LocalProductDatabase.shared.findItem(by: rep.marcaModelo),
                                   let url = URL(string: item.thumbnail) {
                                    AsyncImage(url: url) { phase in
                                        switch phase {
                                        case .success(let img):
                                            img.resizable().scaledToFill()
                                        case .empty:
                                            ProgressView().frame(width: 60, height: 60)
                                        default:
                                            Image(systemName: "photo")
                                               .resizable()
                                               .scaledToFit()
                                        }
                                    }
                                    .frame(width: 60, height: 60)
                                    .cornerRadius(8)
                                } else {
                                    Color.gray.opacity(0.2)
                                        .frame(width: 60, height: 60)
                                        .cornerRadius(8)
                                }

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(rep.marcaModelo).font(.headline)

                                    HStack {
                                        Label("Cliente:", systemImage: "person")
                                        Text(rep.cliente)
                                    }
                                    .font(.subheadline)

                                    HStack {
                                        Label("Fecha:", systemImage: "calendar")
                                        Text(rep.fechaIngreso.formatted(date: .long, time: .omitted))
                                    }
                                    .font(.subheadline)

                                    HStack {
                                        Label("Técnico:", systemImage: "wrench")
                                        Text(rep.tecnicoAsignado?.nombre ?? "Sin asignar")
                                    }
                                    .font(.caption)
                                }
                                Spacer()
                            }
                            .padding(.vertical, 6)
                        }
                    }
                }
            }
            .navigationTitle("Reparaciones")
            .sheet(item: $selectedReparacion) { rep in
                ReparacionRealizadaForm(reparacion: rep, showSuccess: $showSuccessAlert)
            }
            .alert("✅ Reparación completada", isPresented: $showSuccessAlert) {
                Button("OK", role: .cancel) {}
            }
        }
    }
}
