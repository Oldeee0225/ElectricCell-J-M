import SwiftUI
import SwiftData

struct Remiders: View {
    @Query private var recordatorios: [Recordatorio]
    @Environment(\.modelContext) private var modelContext

    private let backgroundColors: [Color] = [
        Color(red: 0.95, green: 0.85, blue: 0.85),
        Color(red: 0.85, green: 0.95, blue: 0.85),
        Color(red: 0.85, green: 0.85, blue: 0.95),
        Color(red: 0.95, green: 0.95, blue: 0.85),
        Color(red: 0.95, green: 0.85, blue: 0.95),
        Color(red: 0.85, green: 0.95, blue: 0.95),
    ]

    var body: some View {
        NavigationView {
            List {
                ForEach(Array(recordatorios.enumerated()), id: \.element.id) { index, recordatorio in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(recordatorio.texto)
                                .font(.body)
                            Text(recordatorio.fechaRecordatorio, style: .time)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        Spacer()
                    }
                    .padding()
                    .background(backgroundColors[index % backgroundColors.count])
                    .cornerRadius(8)
                }
            }
            .navigationTitle("Recordatorios")
        }
    }
}

#Preview {
    Remiders()
}
