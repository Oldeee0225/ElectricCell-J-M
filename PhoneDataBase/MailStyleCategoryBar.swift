import SwiftUI

struct MailStyleCategoryBar: View {
    @Binding var selected: String
    let categories: [(icon: String, label: String)]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(categories, id: \.label) { item in
                    Button(action: {
                        withAnimation {
                            selected = item.label
                        }
                    }) {
                        VStack(spacing: 4) {
                            Image(systemName: item.icon)
                                .font(.system(size: 16))
                                .foregroundColor(selected == item.label ? .white : .gray)
                            Text(item.label)
                                .font(.caption2)
                                .foregroundColor(selected == item.label ? .white : .gray)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(selected == item.label ? Color.blue : Color(.systemGray5))
                        )
                        .transition(.scale)
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal)
            .multilineTextAlignment(.center)
            .contentShape(Rectangle())
            .frame(maxHeight: 60)
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }
}

// ✅ Preview separado y con valores de prueba
#Preview {
    @State var selected = "Celulares"
    return MailStyleCategoryBar(
        selected: $selected,
        categories: [
            (icon: "person.crop.circle", label: "Celulares"),
            (icon: "ipad.landscape", label: "Tablets"),
            (icon: "laptopcomputer", label: "Computadoras")
        ]
    )
}
