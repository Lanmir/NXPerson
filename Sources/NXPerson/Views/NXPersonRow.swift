//
//  File.swift
//  
//
//  Created by Varshaa vasundra sivakumar on 14/04/26.
//

import SwiftUI
import NXDomain

public struct NXPersonRow: View {

    let person: Person

    public init(person: Person) {
        self.person = person
    }

    public var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(person.name)
                    .font(.headline)

                Text(person.tagline)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }

            Spacer()

            Text(person.deviceType.rawValue.uppercased())
                .font(.caption)
                .padding(6)
                .background(person.deviceType == .android ? Color.green.opacity(0.2) : Color.blue.opacity(0.2))
                .cornerRadius(6)
        }
        .padding(.vertical, 8)
    }
}
