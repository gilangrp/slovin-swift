//
//  ArticleView.swift
//  slovin
//
//  Created by Gilang Rizki on 10/02/26.
//

import SwiftUI

struct ArticleView: View {
    @StateObject private var viewModel = ArticleViewModel()

    var body: some View {
        List {
            ForEach(viewModel.articles) { article in
                NavigationLink(destination: Text(article.content).padding().navigationTitle(article.title)) {
                    ArticleRow(article: article)
                }
            }
            .listRowSeparator(.hidden)
            .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
        }
        .listStyle(.plain)
        .navigationTitle("Articles")
    }
}

struct ArticleRow: View {
    let article: Article

    var body: some View {
        HStack(spacing: 16) {
            Image(article.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 80, height: 80)
                .clipped()
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 4) {
                Text(article.title)
                    .font(.headline)
                    .lineLimit(2)
                Text("by \(article.author)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
    }
}