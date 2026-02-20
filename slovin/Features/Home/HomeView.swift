//
//  HomeView.swift
//  slovin
//
//  Created by Gilang Rizki on 10/02/26.
//

import SwiftUI

struct HomeView: View {
    // Data statis untuk HomeView
    private let quote = "The simple things are also the most extraordinary things, and only the wise can see them."
    private let author = "Paulo Coelho"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("Selamat Datang,")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Text("Temukan kedamaian dalam kesederhanaan.")
                        .font(.headline)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)

                Image("mental-health")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 204)
                    .cornerRadius(16)
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal)
                    
                
                // Quote of the day
                VStack(alignment: .leading, spacing: 12) {
                    Image(systemName: "quote.opening")
                        .font(.largeTitle)
                        .foregroundColor(.gray.opacity(0.5))
                    Text(quote)
                        .font(.system(.title2, design: .serif))
                        .italic()
                    Text("— \(author)")
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(16)
                .padding(.horizontal)

                Spacer()
            }
            .padding(.top)
        }
        .navigationTitle("Slovin")
        .navigationBarTitleDisplayMode(.inline)
    }
}
