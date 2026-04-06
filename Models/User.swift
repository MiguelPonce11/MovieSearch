//
//  User.swift
//  MovieSearch
//
import Foundation
import SwiftData

@Model
class User {
    var email: String
    var password: String // En una app real, esto se encripta
    
    init(email: String, password: String) {
        self.email = email
        self.password = password
    }
}
//  Created by Miguel Ponce on 06/04/26.
//

