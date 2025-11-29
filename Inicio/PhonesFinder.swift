import SwiftUI
import Foundation
import SwiftData

@MainActor
class PhonesFinder: ObservableObject {
    @Published var searchText: String = ""
    @Published var products: [ProductItem] = []
    @Published var isLoading: Bool = false
    @Published var selectedCategory: String = "Celulares"
    @Published var selectedBrand: String? = nil

    let categories = [
        (icon: "person.crop.circle", label: "Celulares"),
        (icon: "ipad.landscape", label: "Tablets"),
        (icon: "laptopcomputer", label: "Computadoras")
    ]

    let recommended: [ProductItem] = [
        ProductItem(name: "iPhone 15 Pro", brand: "Apple", os: "iOS 17", storage: "128 GB / 256 GB", battery: "3274 mAh", camera: "48 MP + 12 MP", display: "6.1'' OLED", dimensions: "146.6 x 70.6 x 8.3 mm", thumbnail: "https://cdn.phonespecs.io/iphone15pro.jpg"),
        ProductItem(
            name: "Samsung Galaxy Tab S7+", brand: "Samsung", os: "Android 10", storage: "128 GB / 256 GB / 512 GB", battery: "10090 mAh", camera: "13 MP + 5 MP", display: "12.4'' Super AMOLED", dimensions: "285 x 185 x 5.7 mm", thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-tab-s7-plus-1.jpg"
        ),
        ProductItem(name: "Poco F6 Pro", brand: "Poco", os: "Android 14", storage: "256 GB", battery: "5000 mAh", camera: "50 MP + 8 MP", display: "6.67'' AMOLED", dimensions: "160.9 x 75 x 8.2 mm", thumbnail: "https://cdn.phonespecs.io/poco-f6pro.jpg")
    ]


    func search() {
            isLoading = true

            let allItems = LocalProductDatabase.shared.products
                .first(where: { $0.category == selectedCategory })?.items ?? []

            var results = allItems

            if let brand = selectedBrand {
                results = results.filter { $0.brand.lowercased() == brand.lowercased() }
            }

            if !searchText.trimmingCharacters(in: .whitespaces).isEmpty {
                let query = searchText.lowercased()
                results = results.filter {
                    $0.name.lowercased().contains(query) || $0.brand.lowercased().contains(query)
                }
            }

            products = results
            isLoading = false
        }
    }

    
    struct PhoneFinderView: View {
        @StateObject private var viewModel = PhonesFinder()
        @EnvironmentObject var session: UserSession
        
        var body: some View {
            NavigationStack {
                VStack(spacing: 16) {
                    MailStyleCategoryBar(selected: $viewModel.selectedCategory, categories: viewModel.categories)
                        .onChange(of: viewModel.selectedCategory) { _ in
                            withAnimation {
                                viewModel.search()
                            }
                        }
                    
                    let currentBrands: [String] = {
                        switch viewModel.selectedCategory {
                        case "Celulares": return ["Apple", "Samsung", "Xiaomi", "Huawei", "Poco", "Honor", "ZTE", "Asus"]
                            
                        case "Tablets": return ["Apple", "Samsung", "Lenovo","Xiaomi"]
                            
                        case "Computadoras": return ["Apple", "Asus", "HP", "Lenovo", "Dell"]
                        default: return []
                        }
                    }()
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(currentBrands, id: \.self) { brand in
                                Button(action: {
                                    withAnimation {
                                        viewModel.selectedBrand = viewModel.selectedBrand == brand ? nil : brand
                                        viewModel.search()
                                    }
                                }) {
                                    Text(brand)
                                        .font(.caption)
                                        .padding(8)
                                        .background(
                                            RoundedRectangle(cornerRadius: 12)
                                                .fill(viewModel.selectedBrand == brand ? Color.cyan : Color.gray.opacity(0.2))
                                        )
                                        .foregroundColor(viewModel.selectedBrand == brand ? .white : .primary)
                                }
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal)
                        .multilineTextAlignment(.center)
                    }
                    HStack {
                        TextField("Buscar modelo o marca...", text: $viewModel.searchText)
                            .textFieldStyle(.roundedBorder)
                            .padding(.horizontal)
                            .onSubmit {
                                withAnimation {
                                    viewModel.search()
                                }
                            }
                        
                        Button {
                            withAnimation {
                                viewModel.search()
                            }
                        } label: {
                            Image(systemName: "magnifyingglass")
                                .font(.title2)
                                .padding(.trailing)
                        }
                    }
                    
                    if viewModel.isLoading {
                        ProgressView("Buscando...")
                            .padding()
                    } else {
                        List(viewModel.products.isEmpty ? viewModel.recommended : viewModel.products) { item in
                            NavigationLink {
                                LocalProductDetailScreen(product: item, category: viewModel.selectedCategory)
                                    .environmentObject(session)
                            } label: {
                                HStack(spacing: 16) {
                                    AsyncImage(url: URL(string: item.thumbnail)) { image in
                                        image.resizable().scaledToFill()
                                    } placeholder: {
                                        Color.gray.opacity(0.2)
                                    }
                                    .frame(width: 60, height: 60)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                    
                                    VStack(alignment: .leading) {
                                        Text(item.name).font(.headline)
                                        Text(item.brand).font(.subheadline).foregroundColor(.secondary)
                                    }
                                }
                                .padding(.vertical, 8)
                            }
                            .transition(.slide)
                        }
                        .listStyle(.plain)
                    }
                    
                    Spacer()
                }
                .navigationTitle("Catálogo Interno")
                .onAppear {
                    viewModel.products = []
                }
            }
        }
    }
    
    struct LocalProductDetailScreen: View {
        let product: ProductItem
        let category: String
        
        @Environment(\.modelContext) private var context
        @EnvironmentObject var session: UserSession
        
        @State private var isFavorite = false
        @State private var isAddedToInventory = false
        @State private var showSuccessAlert = false
        @State private var showForm = false
        
        
        var body: some View {
            ScrollView {
                VStack(spacing: 16) {
                    // Imagen
                    AsyncImage(url: URL(string: product.thumbnail)) { image in
                        image
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(16)
                    } placeholder: {
                        Color.gray.opacity(0.2)
                            .frame(height: 200)
                            .cornerRadius(16)
                    }
                    
                    // Título
                    Text(product.name)
                        .font(.title2.bold())
                        .multilineTextAlignment(.center)
                    
                    Text(product.brand)
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    // Botones de acción
                    HStack(spacing: 20) {
                        Button {
                            isFavorite.toggle()
                        } label: {
                            Label(isFavorite ? "Guardado" : "Favorito", systemImage: isFavorite ? "heart.fill" : "heart")
                                .padding(10)
                                .background(Color.pink.opacity(0.1))
                                .cornerRadius(10)
                        }
                        
                        Button {
                            showForm = true
                        } label: {
                            Label("Agregar al Inventario", systemImage: "plus.circle")
                                .padding(10)
                                .background(Color.blue.opacity(0.1))
                                .cornerRadius(10)
                        }
                        .sheet(isPresented: $showForm) {
                            AgregarAlInventarioFormView(
                                product: product,
                                category: category,
                                showSuccess: $showSuccessAlert
                            )
                            .environmentObject(session)
                        }
                    }
                    .font(.subheadline)
                    .foregroundColor(.blue)
                    
                    Divider()
                    
                    // Especificaciones
                    VStack(alignment: .leading, spacing: 12) {
                        SpecificationsRow(icon: "cpu", title: "Sistema Operativo", value: product.os)
                        SpecificationsRow(icon: "internaldrive", title: "Almacenamiento", value: product.storage)
                        SpecificationsRow(icon: "battery.100", title: "Batería", value: product.battery)
                        SpecificationsRow(icon: "camera", title: "Cámara", value: product.camera)
                        SpecificationsRow(icon: "display", title: "Pantalla", value: product.display)
                        SpecificationsRow(icon: "ruler", title: "Dimensiones", value: product.dimensions)
                    }
                    .padding(.horizontal)
                }
                .padding()
            }
            .navigationTitle("Detalles")
            .navigationBarTitleDisplayMode(.inline)
            .alert("¡Producto agregado al inventario!", isPresented: $showSuccessAlert) {
                Button("OK", role: .cancel) { }
            }
        }
        
        struct AgregarAlInventarioFormView: View {
            @Environment(\.dismiss) private var dismiss
            @Environment(\.modelContext) private var context
            @EnvironmentObject var session: UserSession
            
            let product: ProductItem
            let category: String
            @Binding var showSuccess: Bool
            
            @State private var name: String
            @State private var details: String = ""
            @State private var quantity: Int = 1
            @State private var priceText: String = ""
            
            init(product: ProductItem, category: String, showSuccess: Binding<Bool>) {
                self.product = product
                self.category = category
                self._showSuccess = showSuccess
                _name = State(initialValue: product.name)
            }
            
            var body: some View {
                NavigationStack {
                    Form {
                        TextField("Nombre", text: $name)
                        TextField("Descripción", text: $details)
                        Stepper("Cantidad: \(quantity)", value: $quantity, in: 1...999)
                        TextField("Precio", text: $priceText).keyboardType(.decimalPad)
                    }
                    .navigationTitle("Agregar al Inventario")
                    .toolbar {
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("Cancelar") {
                                dismiss()
                            }
                        }
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button("Guardar") {
                                guardarEnInventario()
                                dismiss()
                            }
                        }
                    }
                }
            }
            
            private func guardarEnInventario() {
                let price = Double(priceText) ?? 0.0
                
                let nuevoItem = InventoryItem(
                    name: name,
                    details: details,
                    quantity: quantity,
                    price: price,
                    category: category,
                    username: session.currentUser?.username ?? "Invitado"
                )
                
                context.insert(nuevoItem)
                
                do {
                    try context.save()
                    showSuccess = true
                } catch {
                    print("❌ Error al guardar: \(error.localizedDescription)")
                }
            }
        }
        
        #Preview {
            PhoneFinderView()
                .environmentObject(UserSession())
        }
    }

