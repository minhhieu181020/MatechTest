//
//  User.swift
//  Matech Test HieuNM
//
//  Created by Nguyễn Minh Hiếu on 2/12/25.
//

import Foundation


struct User {
    let id = UUID()
    let name: String
    let age: Int
    let gender: String
    var isActive: Bool
    let introduce: String
}
