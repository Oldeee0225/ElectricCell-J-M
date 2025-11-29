import SwiftUI
import SwiftData

@main
struct MyApp: App {
    @StateObject private var session = UserSession()
    @StateObject private var usercom = Usercom()

    let modelContainer: ModelContainer
    
    init() {
        let types: [any PersistentModel.Type] = [
            User.self,
            InventoryItem.self,
            Venta.self,
            ResumenVentasDelDia.self,
            Nota.self,
            Recordatorio.self,
            Tecnico.self,
            Reparacion.self
        ]

        do {
            for type in types {
                print("🧪 Probando modelo: \(type)")
            }

            let schema = Schema(types)
            modelContainer = try ModelContainer(for: schema)
        } catch {
            fatalError("❌ No pude inicializar el contenedor:\n\(error.localizedDescription)")
        }
    }

    
    var body: some Scene {
        WindowGroup {
            FirstScreen()
                .environmentObject(session)
                .environmentObject(usercom)
                .modelContainer(modelContainer)
        }
    }
}

