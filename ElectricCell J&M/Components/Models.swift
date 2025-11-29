import Foundation
import SwiftData
import CryptoKit
import Combine


@Model
class User: Identifiable {
    var id = UUID()
    var username: String
    var email: String
    var hashedPassword: String
    var rawPassword: String? 

    var createdAt: Date = Date.now

    @Attribute(.externalStorage)
    var photoData: Data?

    init(
        username: String,
        email: String,
        hashedPassword: String,
        rawPassword: String? = nil,
        createdAt: Date = Date.now,
        photoData: Data? = nil,

    ) {
        self.username = username
        self.email = email
        self.hashedPassword = hashedPassword
        self.rawPassword = rawPassword
        self.createdAt = createdAt
        self.photoData = photoData
    }
}


@Model
class InventoryItem: Identifiable {
    @Attribute(.unique) var id: UUID = UUID()
    var name: String
    var details: String
    var quantity: Int
    var price: Double
    var category: String
    var dateAdded: Date
    var username: String

    init(name: String, details: String, quantity: Int, price: Double, category: String, username: String) {
        self.name = name
        self.details = details
        self.quantity = quantity
        self.price = price
        self.category = category
        self.dateAdded = Date()
        self.username = username
    }
}

@Model
class Venta: Identifiable {
    @Attribute(.unique) var id: UUID = UUID()
    var itemName: String
    var quantitySold: Int
    var totalPrice: Double
    var categoria: String
    var username: String
    var fecha: Date
    var resumenID: UUID?

    init(itemName: String, quantitySold: Int, totalPrice: Double, categoria: String, username: String, fecha: Date = Date(),resumenID: UUID? = nil) {
        self.itemName = itemName
        self.quantitySold = quantitySold
        self.totalPrice = totalPrice
        self.categoria = categoria
        self.username = username
        self.fecha = fecha
        self.resumenID = resumenID
    }
}

@Model
class ResumenVentasDelDia: Identifiable {
    @Attribute(.unique) var id: UUID = UUID()
    var fecha: Date
    var montoTotal: Double
    var categoria: String?
    var username: String

    init(fecha: Date = Calendar.current.startOfDay(for: Date()), montoTotal: Double, categoria: String? = nil, username: String) {
        self.fecha = fecha
        self.montoTotal = montoTotal
        self.categoria = categoria
        self.username = username
    }
}


@Model
class Nota: Identifiable {
    var id = UUID()
    var titulo: String
    var contenido: String
    var fechaCreacion: Date

    init(titulo: String, contenido: String, fechaCreacion: Date = Date()) {
        self.titulo = titulo
        self.contenido = contenido
        self.fechaCreacion = fechaCreacion
    }
}

@Model
class Recordatorio: Identifiable {
    @Attribute(.unique) var id: UUID = UUID()
    var texto: String
    var fechaRecordatorio: Date  

    init(texto: String, fechaRecordatorio: Date) {
        self.texto = texto
        self.fechaRecordatorio = fechaRecordatorio
    }
}


@Model
class LocalPhone: Identifiable {
    @Attribute(.unique) var id: UUID = UUID()
    var modelName: String
    var brandName: String
    var imageUrl: String

    @Attribute(.externalStorage)
    var specsJson: String  // JSON codificado del diccionario

    init(modelName: String, brandName: String, imageUrl: String, specs: [String: String]) {
        self.modelName = modelName
        self.brandName = brandName
        self.imageUrl = imageUrl
        let jsonData = try? JSONEncoder().encode(specs)
        self.specsJson = String(data: jsonData ?? Data(), encoding: .utf8) ?? "{}"
    }
}

@Model
class Reparacion: Identifiable {
    @Attribute(.unique) var id: UUID = UUID()
    var cliente: String
    var telefono: String
    var tipo: String
    var marcaModelo: String
    var problema: String
    var fechaIngreso: Date
    var observaciones: String
    var tecnicoAsignado: Tecnico?
    var estado: String  

    init(
        cliente: String,
        telefono: String,
        tipo: String,
        marcaModelo: String,
        problema: String,
        fechaIngreso: Date,
        observaciones: String,
        tecnicoAsignado: Tecnico? = nil,
        estado: String = "Pendientes" 
    ) {
        self.cliente = cliente
        self.telefono = telefono
        self.tipo = tipo
        self.marcaModelo = marcaModelo
        self.problema = problema
        self.fechaIngreso = fechaIngreso
        self.observaciones = observaciones
        self.tecnicoAsignado = tecnicoAsignado
        self.estado = estado
    }
}


@Model
class Tecnico: Identifiable, Hashable {
    @Attribute(.unique) var id: UUID = UUID()
    var nombre: String
    var Apellido: String
    var especialidad: String
    var telefono: String

    init(nombre: String, apellido: String, especialidad: String, telefono: String) {
        self.nombre = nombre
        self.Apellido = apellido
        self.especialidad = especialidad
        self.telefono = telefono
    }

    static func == (lhs: Tecnico, rhs: Tecnico) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}




// Class

class UserSession: ObservableObject {
    @Published var currentUser: User?

    func login(user: User) {
        currentUser = user
    }
    
    func logout() {
        currentUser = nil
    }
}

class Usercom: ObservableObject {
    @Published var username: String = ""
    @Published var email: String = ""
    @Published var password: String = ""
}


