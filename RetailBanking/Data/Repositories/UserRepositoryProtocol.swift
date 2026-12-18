//
//  UserRepositoryProtocol.swift
//  RetailBanking
//
//  Created by Sravani Kadali on 17/12/26.
//

import Foundation
protocol UserRepositoryProtocol {
    func fetchUsers() async throws -> [User]
}

class UserRepository: UserRepositoryProtocol {
    
    private let networkManager: NetworkManager
    init(networkManager: NetworkManager) {
        self.networkManager = networkManager
    }
    
    
    func fetchUsers() async throws -> [User] {
        try await networkManager.fetchUsers()
    }
    
}
