import SwiftUI

struct AnimatedCategoryBar: View {
    @Binding var selected: String
    let categories: [(icon: String, label: String)]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(categories, id: \.label) { item in
                    Button(action: {
                        withAnimation(.spring()) {
                            selected = item.label
                        }
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: item.icon)
                                .font(.system(size: 16))
                                .foregroundColor(selected == item.label ? .white : .gray)

                            if selected == item.label {
                                Text(item.label)
                                    .font(.caption)
                                    .foregroundColor(.white)
                                    .transition(.opacity.combined(with: .move(edge: .trailing)))
                            }
                        }
                        .padding(.vertical, 10)
                        .padding(.horizontal, selected == item.label ? 16 : 12)
                        .background(
                            RoundedRectangle(cornerRadius: 22)
                                .fill(selected == item.label ? Color.purple : Color(.systemGray5))
                        )
                        .animation(.easeInOut(duration: 0.25), value: selected)
                    }
                }
            }
            .padding(.horizontal)
            .frame(maxWidth: .infinity, alignment: .center)
        }
    }
}
