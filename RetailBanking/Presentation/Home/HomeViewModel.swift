//
//  HomeViewModel.swift
//  RetailBanking
//
//  Created by Sravani Kadali on 17/12/26.
//

import Foundation
import Combine

class HomeViewModel: ObservableObject {

    @Published var customer: User?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let fetchCustomerUseCase: FetchCustomerUseCase

    init(fetchCustomerUseCase: FetchCustomerUseCase) {
        self.fetchCustomerUseCase = fetchCustomerUseCase
    }

    @MainActor
    func fetchCustomer() async {
        guard customer == nil, !isLoading else {
                return
            }
        isLoading = true
        errorMessage = nil

        do {
            let user = try await fetchCustomerUseCase.execute()
            customer = user

        } catch {
            errorMessage = "Unable to fetch customer details"

        }

        isLoading = false
    }
    func clearCustomer() {
        customer = nil
        errorMessage = nil
        isLoading = false
    }
}
