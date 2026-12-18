//
//  FetchCustomerUseCase.swift
//  RetailBanking
//
//  Created by Sravani Kadali on 17/12/26.
//

import Foundation
class FetchCustomerUseCase{
    
    private let customerRepository: UserRepositoryProtocol
    init(customerRepository: UserRepositoryProtocol) {
        self.customerRepository = customerRepository
    }
    
    func execute() async throws -> User {
      let users =  try await customerRepository.fetchUsers()
        guard let customer = users.first(where: { $0.id == 1 }) else {
            throw URLError(.cannotParseResponse)
        }
        return customer
    }
}
