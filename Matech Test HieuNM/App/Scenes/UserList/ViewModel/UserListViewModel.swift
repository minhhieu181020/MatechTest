//
//  UserListViewModel.swift
//  Matech Test HieuNM
//
//  Created by Nguyễn Minh Hiếu on 2/12/25.
//


import RxSwift
import RxCocoa

final class UserListViewModel {

    let users = BehaviorRelay<[User]>(value: [])
    private let disposeBag = DisposeBag()

    init() {
        users.accept(generateRandomUsers(count: 30))
    }

    func toggleStatus(for userId: UUID) {
        users.accept(users.value.map { user in
            var updatedUser = user
            if user.id == userId {
                updatedUser.isActive.toggle()
            }
            return updatedUser
        })
    }

    private func generateRandomUsers(count: Int) -> [User] {
        return (1...count).map { index in
            User(
                name: "User Name \(index)",
                age: Int.random(in: 18...60),
                gender: Bool.random() ? "Male" : "Female",
                isActive: Bool.random(),
                introduce: String(repeating: "Công ty MATECHMOBILE ", count: 10) // > 200 kí tự
            )
        }
    }
}
