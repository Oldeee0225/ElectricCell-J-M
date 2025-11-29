import SwiftUI
import SwiftData

struct CelularesScreen: View {
    @State private var selectedCategory = "Celulares"
    @EnvironmentObject var session: UserSession
    @State private var selectedTab = 0
    
    let categorias = [
        (icon: "iphone.gen2", label: "Celulares"),
        (icon: "ipad", label: "Tablets"),
        (icon: "iphone.case", label: "Covers"),
        (icon: "iphone.app.switcher", label: "Pantallas"),
        (icon: "airpods.max", label: "Accesorios"),
        (icon: "macbook", label: "Computadoras"),
        (icon: "ellipsis", label: "Otros")
    ]
    
    var body: some View {
        NavigationStack {
            VStack {
                
                categoriaSelector
                Divider()
                InventoryListView(category: selectedCategory)
            }
            .navigationTitle("Inventario")
        }
    }
    
    private var categoriaSelector: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Categoría de productos")
                .font(.caption)
                .padding(.leading)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(categorias, id: \.label) { item in
                        Button(action: {
                            withAnimation {
                                selectedCategory = item.label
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
            .padding(.top, 4)
        }
    }
    
    
    struct InventoryListView: View {
        let category: String
        @Environment(\.modelContext) private var context
        @EnvironmentObject var session: UserSession
        
        @Query private var allItems: [InventoryItem]
        
        @State private var searchText: String = ""
        @State private var showingAddItem = false
        @State private var itemToEdit: InventoryItem?
        
        var filteredItems: [InventoryItem] {
            allItems
                .filter { $0.category == category }
                .filter { $0.username == session.currentUser?.username }
                .filter {
                    searchText.isEmpty ||
                    $0.name.localizedCaseInsensitiveContains(searchText) ||
                    $0.details.localizedCaseInsensitiveContains(searchText)
                }
        }
        
        var body: some View {
            VStack {
                TextField("Buscar producto...", text: $searchText)
                    .padding(10)
                    .background(Color.gray.opacity(0.15))
                    .cornerRadius(10)
                    .padding(.horizontal)
                
                HStack {
                    Text("\(filteredItems.count) items")
                        .font(.headline)
                        .foregroundColor(.gray)
                    Spacer()
                }
                .padding(.horizontal)
                
                List {
                    ForEach(filteredItems) { item in
                        InventoryItemRow(
                            item: item,
                            onEdit: { itemToEdit = item },
                            onDelete: {
                                context.delete(item)
                                try? context.save()
                            }
                        )
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingAddItem = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddItem) {
                AddInventoryItemView(category: category)
                    .environmentObject(session)
            }
            .sheet(item: $itemToEdit) { item in
                EditInventoryItemView(item: item)
            }
        }
        
        
        // MARK: - ROW VIEW
        
        struct InventoryItemRow: View {
            let item: InventoryItem
            let onEdit: () -> Void
            let onDelete: () -> Void
            
            var body: some View {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(item.quantity)\nUds.\nStock")
                            .font(.caption)
                            .foregroundColor(item.quantity > 0 ? .green : .red)
                            .multilineTextAlignment(.center)
                        Spacer()
                    }
                    .frame(width: 50)
                    
                    VStack(alignment: .leading) {
                        Text(item.name.capitalized)
                            .font(.headline)
                        Text(item.details)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing) {
                        Text(String(format: "%.2f USD", item.price))
                            .font(.subheadline)
                            .foregroundColor(.green)
                        Text("Vender")
                            .font(.footnote)
                            .foregroundColor(.blue)
                        Text(formatDate(item.dateAdded))
                            .font(.caption2)
                            .foregroundColor(.gray)
                    }
                }
                
                .padding(8)
                .contextMenu {
                    Button("Editar") {
                        onEdit()
                    }
                    Button("Eliminar", role: .destructive) {
                        onDelete()
                    }
                }
            }
            
            func formatDate(_ date: Date) -> String {
                let formatter = DateFormatter()
                formatter.dateStyle = .medium
                formatter.timeStyle = .none
                return formatter.string(from: date)
            }
        }
        
        
        struct AddInventoryItemView: View {
            @Environment(\.dismiss) private var dismiss
            @Environment(\.modelContext) private var context
            @EnvironmentObject var session: UserSession
            
            var category: String
            
            @State private var name = ""
            @State private var details = ""
            @State private var quantity = 1
            @State private var price = ""
            
            var body: some View {
                NavigationStack {
                    Form {
                        TextField("Nombre", text: $name)
                        TextField("Descripción", text: $details)
                        Stepper("Cantidad: \(quantity)", value: $quantity, in: 1...999)
                        TextField("Precio", text: $price)
                            .keyboardType(.decimalPad)
                    }
                    .navigationTitle("Nuevo Item")
                    .toolbar {
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("Cancelar") {
                                dismiss()
                            }
                        }
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button("Agregar") {
                                guard !name.isEmpty, !details.isEmpty,
                                      let prc = Double(price),
                                      let username = session.currentUser?.username
                                else { return }
                                
                                let newItem = InventoryItem(
                                    name: name,
                                    details: details,
                                    quantity: quantity, // ✅ ya es Int
                                    price: prc,
                                    category: category,
                                    username: username
                                )
                                
                                context.insert(newItem)
                                try? context.save()
                                dismiss()
                            }
                            
                        }
                    }
                }
            }
        }
        
        
        // MARK: - EDIT ITEM
        
        struct EditInventoryItemView: View {
            @Environment(\.dismiss) private var dismiss
            @Bindable var item: InventoryItem
            
            var body: some View {
                NavigationView {
                    Form {
                        TextField("Nombre", text: $item.name)
                            .autocapitalization(.none)
                            .textInputAutocapitalization(.never)
                            .disableAutocorrection(true)
                        
                        TextField("Descripción", text: $item.details)
                            .autocapitalization(.none)
                            .textInputAutocapitalization(.never)
                            .disableAutocorrection(true)
                        
                        TextField("Cantidad", value: $item.quantity, formatter: NumberFormatter())
                            .keyboardType(.numberPad)
                        TextField("Precio", value: $item.price, formatter: NumberFormatter())
                            .keyboardType(.decimalPad)
                    }
                    .navigationTitle("Editar Producto")
                    .toolbar {
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("Cancelar") {
                                dismiss()
                            }
                        }
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button("Guardar") {
                                try? item.modelContext?.save()
                                dismiss()
                            }
                        }
                    }
                }
            }
        }
        
        struct CelularesScreen_Previews: PreviewProvider {
            static var previews: some View {
                NavigationView {
                    CelularesScreen()
                        .modelContainer(for: InventoryItem.self)
                        .environmentObject(UserSession())
                }
            }
        }
    }
}
