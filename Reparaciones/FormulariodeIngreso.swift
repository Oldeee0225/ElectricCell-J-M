    import SwiftUI
    import SwiftData
    import AudioToolbox

struct FormulariodeIngreso: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    @Query private var tecnicos: [Tecnico]
    @State private var selectedTipoReparacion = "Celulares"
    @State private var cliente = ""
    @State private var telefono = ""
    @State private var marcaModelo = ""
    @State private var problema = ""
    @State private var fechaIngreso = Date()
    @State private var observaciones = ""
    @State private var tecnicoSeleccionado: Tecnico?
    @State private var selectedProduct: ProductItem?
    @State private var showDeviceSearch = false
    @State private var showSuccessAlert = false
    
    let categoriasReparacion = [
        (icon: "iphone.gen2", label: "Celulares"),
        (icon: "ipad", label: "Tablets"),
        (icon: "airpods.max", label: "Accesorios"),
        (icon: "macbook", label: "Computadoras"),
        (icon: "ellipsis", label: "Otros")
    ]
    
    var body: some View {
        Form {
            Section(header: Text("Información del Cliente")) {
                TextField("Nombre del cliente", text: $cliente)
                    .autocapitalization(.none)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                TextField("Teléfono", text: $telefono)
                    .keyboardType(.phonePad)
            }
            
            Section(header: Text("Dispositivo")) {
                AnimatedCategoryBar(selected: $selectedTipoReparacion, categories: categoriasReparacion)
                
                HStack {
                    TextField("Marca y modelo", text: $marcaModelo)
                        .padding(12)
                        .background(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.5)))
                        .autocapitalization(.none)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                    
                    Button {
                        showDeviceSearch = true
                    } label: {
                        Image(systemName: "magnifyingglass")
                            .font(.title2)
                            .padding(8)
                            .background(Circle().fill(Color.gray.opacity(0.2)))
                    }
                }
                
                TextField("Problema reportado", text: $problema)
                    .autocapitalization(.none)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
            }
            
            
            Section(header: Text("Detalles adicionales")) {
                DatePicker("Fecha de ingreso", selection: $fechaIngreso, displayedComponents: .date)
                TextEditor(text: $observaciones).frame(height: 80)
            }
            
            Section(header: Text("Técnico asignado")) {
                Picker("Seleccionar técnico", selection: $tecnicoSeleccionado) {
                    Text("Sin asignar").tag(Tecnico?.none)
                    ForEach(tecnicos) { t in
                        Text(t.nombre).tag(Optional(t))
                    }
                }
            }
            
            Section {
                Button(action: guardarReparacion) {
                    HStack { Spacer()
                        Label("Guardar Reparación", systemImage: "checkmark.circle.fill")
                        Spacer()
                    }
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .disabled(cliente.isEmpty || problema.isEmpty)
            }
            
            .navigationTitle("Nueva Reparación")
            .alert("✅ Reparación Agendada", isPresented: $showSuccessAlert) {
                Button("OK") { dismiss() }
            }
            .sheet(isPresented: $showDeviceSearch) {
                NavigationStack {
                    DeviceSearchView(
                        categoria: selectedTipoReparacion,
                        selected: $selectedProduct,
                        manualText: $marcaModelo
                    )
                    .presentationDetents([.medium, .large]) // bottom sheet iOS16 :contentReference[oaicite:1]{index=1}
                }
            }
        }
    }
        
        private func guardarReparacion() {
            let marcaModeloText = selectedProduct.map { "\($0.brand) \($0.name)" } ?? marcaModelo
            let nueva = Reparacion(
                cliente: cliente,
                telefono: telefono,
                tipo: selectedTipoReparacion,
                marcaModelo: marcaModeloText,
                problema: problema,
                fechaIngreso: fechaIngreso,
                observaciones: observaciones,
                tecnicoAsignado: tecnicoSeleccionado
            )
            context.insert(nueva)
            try? context.save()
            AudioServicesPlaySystemSound(1001)
            showSuccessAlert = true
        }
    }
    
    struct DeviceSearchView: View {
        @Environment(\.dismiss) var dismiss
        let categoria: String
        @Binding var selected: ProductItem?
        @Binding var manualText: String
        
        // Estas propiedades faltaban
        @State private var query: String = ""
        @State private var items: [ProductItem] = []
        
        var body: some View {
            List {
                TextField("Buscar...", text: $query)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .onSubmit { applyText() }
                
                if !manualText.isEmpty && selected == nil {
                    Button("Usar: \(manualText)") {
                        selected = nil
                        dismiss()
                    }
                }
                
                ForEach(filteredItems) { item in
                    Button {
                        selected = item
                        manualText = "\(item.brand) \(item.name)"
                        dismiss()
                    } label: {
                        HStack {
                            Text("\(item.brand) \(item.name)")
                            Spacer()
                            if selected?.id == item.id {
                                Image(systemName: "checkmark")
                            }
                        }
                    }
                }
            }
            .onAppear(perform: loadCategory)
            .navigationTitle("Seleccionar dispositivo")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
            }
        }
        
        private var filteredItems: [ProductItem] {
            guard !query.isEmpty else { return items }
            return items.filter {
                $0.brand.localizedCaseInsensitiveContains(query) ||
                $0.name.localizedCaseInsensitiveContains(query)
            }
        }
        
        private func loadCategory() {
            items = LocalProductDatabase.shared.products
                .first { $0.category == categoria }?.items ?? []
        }
        
        private func applyText() {
            guard !query.isEmpty else { return }
            manualText = query
            selected = nil
            dismiss()
        }
    }
    
    
    #Preview {
        FormulariodeIngreso()
            .modelContainer(for: [Reparacion.self, Tecnico.self])
    }

