import Foundation
import SwiftData
import CryptoKit
import SwiftUI

class SalesLogic {
    
    func realizarVenta(
        item: InventoryItem,
        cantidadVendida: String,
        selectedCategory: String,
        session: UserSession,
        context: ModelContext,
        onSuccess: () -> Void,
        onStockWarning: (String) -> Void,
        onError: (String) -> Void
    ) {
        guard let cantidad = Int(cantidadVendida), cantidad > 0 else {
            onError("Cantidad inválida.")
            return
        }

        if item.quantity == 0 {
            onError("No se puede realizar la venta. El producto está agotado.")
            return
        }

        if item.quantity < cantidad {
            onError("No hay suficiente stock.")
            return
        }

        item.quantity -= cantidad

        let venta = Venta(
            itemName: item.name,
            quantitySold: cantidad,
            totalPrice: Double(cantidad) * item.price,
            categoria: selectedCategory,
            username: session.currentUser?.username ?? "unknown",
            fecha: Date()
        )

        context.insert(venta)

        do {
            try context.save()
            if item.quantity < 3 {
                onStockWarning("Stock bajo para \(item.name). Quedan \(item.quantity) unidades.")
            }
            onSuccess()
        } catch {
            onError("Error al guardar la venta: \(error.localizedDescription)")
        }
    }

    func verificarPassword(
        input: String,
        user: User?,
        onSuccess: () -> Void,
        onFailure: (String) -> Void
    ) {
        guard let user else {
            onFailure("Usuario no encontrado.")
            return
        }

        let hashedInput = SHA256.hash(data: Data(input.utf8))
            .compactMap { String(format: "%02x", $0) }
            .joined()

        if hashedInput == user.hashedPassword {
            onSuccess()
        } else {
            onFailure("Contraseña incorrecta.")
        }
    }

    func guardarResumenVentasDelDia(
        ventas: [Venta],
        selectedCategory: String,
        session: UserSession,
        context: ModelContext,
        onSuccess: () -> Void,
        onError: (String) -> Void
    ) {
        let ventasNoResumenadas = ventas.filter { $0.resumenID == nil }
        let totalHoy = ventasNoResumenadas.reduce(0) { $0 + $1.totalPrice }

        guard totalHoy > 0 else {
            onError("No hay ventas nuevas para resumir.")
            return
        }

        guard let username = session.currentUser?.username else {
            onError("No se encontró el usuario.")
            return
        }

        let resumen = ResumenVentasDelDia(
            montoTotal: totalHoy,
            categoria: selectedCategory,
            username: username
        )

        context.insert(resumen)

        for venta in ventasNoResumenadas {
            venta.resumenID = resumen.id
        }

        do {
            try context.save()
            onSuccess()
        } catch {
            onError("Error al guardar el resumen del día.")
        }
    }


    func cargarVentasDeHoy(
        context: ModelContext,
        username: String,
        onResult: @escaping ([Venta]) -> Void,
        onError: @escaping (String) -> Void
    ) {
        let calendario = Calendar.current
        let inicioDelDia = calendario.startOfDay(for: Date())

        guard let finDelDia = calendario.date(byAdding: .day, value: 1, to: inicioDelDia) else {
            onError("Error al calcular el rango de fechas.")
            return
        }

        let filtro = #Predicate<Venta> { venta in
            venta.fecha >= inicioDelDia &&
            venta.fecha < finDelDia &&
            venta.username == username &&
            venta.resumenID == nil
        }


        do {
            let descriptor = FetchDescriptor<Venta>(predicate: filtro)
            let ventas = try context.fetch(descriptor)
            onResult(ventas)
        } catch {
            onError("❌ Error al cargar ventas: \(error.localizedDescription)")
        }
    }
}
