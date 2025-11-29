import SwiftUI
import SwiftData

struct NoteForm: View {
    var notaExistente: Nota?
    var onSave: (String, String) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var titulo = ""
    @State private var contenido = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Título") {
                    TextField("Ingresa un título", text: $titulo)
                }
                Section("Contenido") {
                    TextEditor(text: $contenido).frame(minHeight: 120)
                }
            }
            .navigationTitle(notaExistente == nil ? "Nueva Nota" : "Editar Nota")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Guardar") {
                        onSave(titulo, contenido)
                        dismiss()
                    }
                    .disabled(titulo.isEmpty || contenido.isEmpty)
                }
            }
            .onAppear {
                if let nota = notaExistente {
                    titulo = nota.titulo
                    contenido = nota.contenido
                }
            }
        }
    }
}

struct ReminderForm: View {
    var recordatorioExistente: Recordatorio?
    var onSave: (String, Date) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var texto = ""
    @State private var fecha = Date()

    var body: some View {
        NavigationStack {
            Form {
                Section("Texto") {
                    TextField("¿Qué recordar?", text: $texto)
                }
                Section("Fecha y hora") {
                    DatePicker("Selecciona la fecha", selection: $fecha, displayedComponents: [.date, .hourAndMinute])
                }
            }
            .navigationTitle(recordatorioExistente == nil ? "Nuevo Recordatorio" : "Editar Recordatorio")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Guardar") {
                        onSave(texto, fecha)
                        dismiss()
                    }
                    .disabled(texto.isEmpty)
                }
            }
            .onAppear {
                if let r = recordatorioExistente {
                    texto = r.texto
                    fecha = r.fechaRecordatorio
                }
            }
        }
    }
}

