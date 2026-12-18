//
//  NetworkManager.swift
//  RetailBanking
//
//  Created by Sravani Kadali on 17/12/26.
//

import Foundation
class NetworkManager {

    func fetchUsers() async throws -> [User] {

        guard let url = URL(
            string: "https://jsonplaceholder.typicode.com/users"
        ) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let users = try JSONDecoder().decode([User].self, from: data)

        return users
    }
}
