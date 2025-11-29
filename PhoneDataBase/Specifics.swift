//
//  Specifics.swift
//  RegisterNotes0.1
//
//  Created by Oldemar Gonzalez on 06/19/25.
//

import SwiftUI

struct SpecificationsRow: View {
    var icon: String
    var title: String
    var value: String?

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .frame(width: 24)
                .foregroundColor(.blue)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                Text(value ?? "N/D")
                    .font(.body)
            }
        }
    }
}


    #Preview {
        SpecificationsRow(icon: "cpu", title: "Sistema Operativo", value: "iOS 17")
    }

