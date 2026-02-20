//
//  ProfileViewModel.swift
//  slovin
//
//  Created by Gilang Rizki on 10/02/26.
//

import Foundation

final class ProfileViewModel: ObservableObject {
    @Published var user: User = User(
        name: "Gilang Pratama",
        profileImageName: "profile-pic",
        joinDate: "Bergabung sejak Februari 2026"
    )
}