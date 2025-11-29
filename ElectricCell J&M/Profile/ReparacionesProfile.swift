import SwiftUI
import SwiftData

struct ReparacionesProfile: View {
    @Environment(\.modelContext) private var context
    @Query(
        filter: #Predicate<Reparacion> { $0.estado == "Pendientes" }
    ) private var pendientes: [Reparacion]

    @Query(
        filter: #Predicate<Reparacion> { $0.estado == "Realizadas" }
    ) private var realizadas: [Reparacion]

    @State private var showAddTecnicoForm = false
    @State private var selectedTab = "Pendientes"
    let tabs = ["Pendientes", "Realizadas"]

    var body: some View {
        NavigationStack {
            VStack {
                Picker("Estado", selection: $selectedTab) {
                    ForEach(tabs, id: \.self) { tab in Text(tab) }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                List {
                    let listData = selectedTab == "Pendientes" ? pendientes : realizadas
                    if listData.isEmpty {
                        Text("No hay reparaciones.")
                            .italic().foregroundColor(.gray).padding()
                    } else {
                        ForEach(listData) { rep in
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Image(systemName: "person")
                                    Text(rep.cliente)
                                        .font(.headline)
                                }
                                
                                HStack {
                                    Image(systemName: "iphone")
                                    Text(rep.marcaModelo)
                                }
                                
                                HStack {
                                    Image(systemName: "calendar")
                                    Text(rep.fechaIngreso.formatted(date: .long, time: .omitted))
                                }
                                
                                HStack {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(rep.estado == "Realizadas" ? .green : .orange)
                                    Text(rep.estado)
                                        .foregroundColor(rep.estado == "Realizadas" ? .green : .orange)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }

                Spacer()

                Button {
                    showAddTecnicoForm = true
                } label: {
                    HStack {
                        Image(systemName: "plus")
                        Text("Agregar Técnico").fontWeight(.semibold)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .shadow(radius: 3)
                    .padding(.horizontal)
                }
                .padding(.bottom)
            }
            .navigationTitle("Reparaciones")
            .sheet(isPresented: $showAddTecnicoForm) {
                AddTecnicoForm()
            }
        }
    }
}


struct AddTecnicoForm: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    
    @State private var nombre = ""
    @State private var apellido = ""
    @State private var especialidad = ""
    @State private var telefono = ""

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Datos del Técnico")) {
                    TextField("Nombre", text: $nombre)
                    TextField("Apellido", text: $apellido)
                    TextField("Especialidad", text: $especialidad)
                    TextField("Teléfono", text: $telefono)
                        .keyboardType(.phonePad)
                }
            }
            .navigationTitle("Nuevo Técnico")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Guardar") {
                        let tecnico = Tecnico(
                            nombre: nombre,
                            apellido: apellido,
                            especialidad: especialidad,
                            telefono: telefono
                        )
                        context.insert(tecnico)
                        try? context.save()
                        dismiss()
                    }
                    .disabled(nombre.isEmpty || apellido.isEmpty || especialidad.isEmpty || telefono.isEmpty)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
            }
        }
    }
}
