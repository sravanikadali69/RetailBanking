//
//  LoginViewModel.swift
//  RetailBanking
//
//  Created by Sravani Kadali on 17/12/26.
//

import Foundation
import Combine

class LoginViewModel: ObservableObject {
    @Published var username: String = ""
    @Published var password: String = ""
    
    @Published var isLoggedIn: Bool = false
    @Published var errorMessage: String?
    
    
    func login() {
        guard !username.isEmpty, !password.isEmpty else {
            errorMessage = "Username and password cannot be empty"
            return
        }
        if username == "admin" && password == "password" {
            errorMessage = nil
            isLoggedIn = true
        } else {
            errorMessage = "Invalid credentials"
        }
        
    }
    func logout() {
        username = ""
        password = ""
        errorMessage = nil
        isLoggedIn = false
    }
}
