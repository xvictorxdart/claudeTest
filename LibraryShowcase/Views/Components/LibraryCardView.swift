//
//  LibraryCardView.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import SwiftUI

struct LibraryCardView: View {
    let library: Library

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header with icon and name
            HStack(spacing: 12) {
                Text(library.icon)
                    .font(.system(size: 40))

                VStack(alignment: .leading, spacing: 4) {
                    Text(library.name)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.primary)

                    Text("v\(library.version)")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.subtitleText)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.subtitleText)
            }

            // Description
            Text(library.description)
                .font(.system(size: 14))
                .foregroundColor(.secondary)
                .lineLimit(2)

            // Tags
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(library.tags, id: \.self) { tag in
                        Text(tag)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.brandPrimaryFallback)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Color.brandPrimaryFallback.opacity(0.1))
                            .cornerRadius(12)
                    }
                }
            }
        }
        .padding(16)
        .cardStyle()
        .padding(.horizontal)
    }
}

// MARK: - Preview
#Preview {
    LibraryCardView(library: Library.sample)
        .previewLayout(.sizeThatFits)
}
