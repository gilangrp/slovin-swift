//
//  ProfileView.swift
//  slovin
//
//  Created by Gilang Rizki on 10/02/26.
//

import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel = ProfileViewModel()

    var body: some View {
        List {
            // Profile Header
            Section {
                VStack(spacing: 16) {
                    Image(viewModel.user.profileImageName)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 120, height: 120)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(Color.gray, lineWidth: 2))

                    VStack {
                        Text(viewModel.user.name)
                            .font(.title)
                            .fontWeight(.bold)
                        Text(viewModel.user.joinDate)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical)
            }
            .listRowBackground(Color.clear)

            // Account Settings
            Section(header: Text("Akun")) {
                Label("Edit Profil", systemImage: "person.fill")
                Label("Notifikasi", systemImage: "bell.fill")
            }

            // More
            Section(header: Text("Lainnya")) {
                Label("Tentang Slovin", systemImage: "info.circle.fill")
                Label("Beri Rating", systemImage: "star.fill")
            }

            // Logout
            Section {
                Button(action: {
                    // Aksi logout
                }) {
                    Label("Keluar", systemImage: "arrow.left.square.fill")
                        .foregroundColor(.red)
                }
            }
        }
        .navigationTitle("Profil")
    }
}