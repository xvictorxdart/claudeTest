//
//  DemoView.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import SwiftUI

struct DemoView: View {
    let demoContent: DemoContent?
    let demoType: Library.DemoType

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            if let content = demoContent {
                Text(content.title)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.primary)

                Text(content.description)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)

                switch demoType {
                case .code:
                    codeSnippetsView(content.codeSnippets)

                case .images:
                    imagesView(content.imageURLs)

                case .video:
                    videoView(content.videoURL)

                case .interactive:
                    interactiveView
                }
            } else {
                Text("No demo available")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .italic()
            }
        }
        .padding()
        .cardStyle()
        .padding(.horizontal)
    }

    // MARK: - Demo Type Views

    @ViewBuilder
    private func codeSnippetsView(_ snippets: [DemoContent.CodeSnippet]?) -> some View {
        if let snippets = snippets {
            ForEach(snippets.indices, id: \.self) { index in
                VStack(alignment: .leading, spacing: 8) {
                    if let description = snippets[index].description {
                        Text(description)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.subtitleText)
                    }

                    ScrollView(.horizontal, showsIndicators: false) {
                        Text(snippets[index].code)
                            .font(.system(size: 12, design: .monospaced))
                            .foregroundColor(.primary)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func imagesView(_ imageURLs: [String]?) -> some View {
        if let imageURLs = imageURLs {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(imageURLs, id: \.self) { urlString in
                        AsyncImage(url: URL(string: urlString)) { image in
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(height: 200)
                        .cornerRadius(8)
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func videoView(_ videoURL: String?) -> some View {
        if let urlString = videoURL {
            Link(destination: URL(string: urlString)!) {
                HStack {
                    Image(systemName: "play.circle.fill")
                        .font(.system(size: 24))

                    Text("Watch Demo Video")
                        .font(.system(size: 16, weight: .medium))
                }
                .foregroundColor(.brandPrimaryFallback)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.brandPrimaryFallback.opacity(0.1))
                .cornerRadius(8)
            }
        }
    }

    private var interactiveView: some View {
        VStack(spacing: 16) {
            Image(systemName: "hand.tap.fill")
                .font(.system(size: 40))
                .foregroundColor(.brandPrimaryFallback)

            Text("Interactive Demo")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.primary)

            Text("This would contain an interactive component demonstration")
                .font(.system(size: 14))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.brandPrimaryFallback.opacity(0.05))
        .cornerRadius(8)
    }
}

// MARK: - Preview
#Preview {
    DemoView(demoContent: Library.sample.demoContent, demoType: .code)
}
