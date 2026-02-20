//
//  ArticleViewModel.swift
//  slovin
//
//  Created by Gilang Rizki on 10/02/26.
//

import Foundation

final class ArticleViewModel: ObservableObject {
    @Published var articles: [Article] = [
        Article(id: "1", title: "Menemukan Ketenangan di Tengah Hiruk Pikuk Kota", author: "Andi Wijaya", content: "Konten lengkap tentang menemukan ketenangan...", imageName: "calm-city"),
        Article(id: "2", title: "Seni 'JOMO' (Joy of Missing Out)", author: "Citra Lestari", content: "Konten lengkap tentang seni JOMO...", imageName: "jomo"),
        Article(id: "3", title: "5 Ritual Pagi untuk Memulai Hari dengan Lambat", author: "Budi Santoso", content: "Konten lengkap tentang ritual pagi...", imageName: "morning-ritual"),
        Article(id: "4", title: "Berkebun di Balkon: Menghijaukan Ruang Sempit", author: "Dewi Anggraini", content: "Konten lengkap tentang berkebun di balkon...", imageName: "balcony-garden"),
        Article(id: "5", title: "Cara Meditasi Singkat untuk Pemula", author: "Eka Prasetya", content: "Konten lengkap tentang meditasi untuk pemula...", imageName: "meditation")
    ]
}