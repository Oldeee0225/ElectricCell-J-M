import SwiftUI
import SwiftData

struct NotesScreen: View {
    @Query private var notas: [Nota]
    @Query private var recordatorios: [Recordatorio]

    @Environment(\.modelContext) private var modelContext
    @State private var selectedCategory = "Notas"

    @State private var showNoteForm = false
    @State private var showReminderForm = false

    @State private var notaAEditar: Nota?
    @State private var recordatorioAEditar: Recordatorio?

    let categories = [
        (icon: "note.text", label: "Notas"),
        (icon: "bell", label: "Recordatorios")
    ]

    var body: some View {
        NavigationStack {
            VStack {
                AnimatedCategoryBar(selected: $selectedCategory, categories: categories)
                    .padding(.top)

                List {
                    if selectedCategory == "Notas" {
                        ForEach(notas) { nota in
                            Button {
                                notaAEditar = nota
                                showNoteForm = true
                            } label: {
                                VStack(alignment: .leading) {
                                    Text(nota.titulo).font(.headline)
                                    Text(nota.contenido).font(.subheadline)
                                    Text(nota.fechaCreacion, style: .date)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                .padding(.vertical, 4)
                            }
                            .swipeActions {
                                Button(role: .destructive) {
                                    modelContext.delete(nota)
                                    try? modelContext.save()
                                } label: {
                                    Label("Eliminar", systemImage: "trash")
                                }
                            }
                        }
                    } else {
                        ForEach(recordatorios) { recordatorio in
                            Button {
                                recordatorioAEditar = recordatorio
                                showReminderForm = true
                            } label: {
                                VStack(alignment: .leading) {
                                    Text(recordatorio.texto).font(.headline)
                                    Text(recordatorio.fechaRecordatorio, style: .date)
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                                .padding(.vertical, 4)
                            }
                            .swipeActions {
                                Button(role: .destructive) {
                                    modelContext.delete(recordatorio)
                                    try? modelContext.save()
                                } label: {
                                    Label("Eliminar", systemImage: "trash")
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Notas y Recordatorios")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        if selectedCategory == "Notas" {
                            notaAEditar = nil
                            showNoteForm = true
                        } else {
                            recordatorioAEditar = nil
                            showReminderForm = true
                        }
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showNoteForm) {
                NoteForm(
                    notaExistente: notaAEditar,
                    onSave: { titulo, contenido in
                        if let nota = notaAEditar {
                            nota.titulo = titulo
                            nota.contenido = contenido
                        } else {
                            let nuevaNota = Nota(titulo: titulo, contenido: contenido)
                            modelContext.insert(nuevaNota)
                        }
                        try? modelContext.save()
                    }
                )
            }
            .sheet(isPresented: $showReminderForm) {
                ReminderForm(
                    recordatorioExistente: recordatorioAEditar,
                    onSave: { texto, fecha in
                        if let rec = recordatorioAEditar {
                            rec.texto = texto
                            rec.fechaRecordatorio = fecha
                        } else {
                            let nuevo = Recordatorio(texto: texto, fechaRecordatorio: fecha)
                            modelContext.insert(nuevo)
                        }
                        try? modelContext.save()
                    }
                )
            }
        }
    }
}


#Preview {
    NotesScreen()
}
