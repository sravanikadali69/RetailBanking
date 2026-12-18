//
//  HomeView.swift
//  RetailBanking
//
//  Created by Sravani Kadali on 17/12/26.
//

import SwiftUI

struct HomeView: View {

    @ObservedObject var viewModel: HomeViewModel

    private let accounts = MockAccountData.accounts

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    // Welcome Section
                    VStack(alignment: .leading, spacing: 8) {

                        Text("Welcome back!")
                            .font(.title2)
                            .foregroundColor(.secondary)

                        if let customer = viewModel.customer {

                            Text(customer.name)
                                .font(.largeTitle)
                                .fontWeight(.bold)

                            Text("@\(customer.username)")
                                .foregroundColor(.secondary)

                            Text(customer.email)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }

                    // Loading State
                    if viewModel.isLoading {

                        ProgressView("Loading customer details...")
                            .frame(maxWidth: .infinity)
                            .padding()

                    } else if let error = viewModel.errorMessage {

                        // Error State
                        VStack(spacing: 12) {

                            Text(error)
                                .foregroundColor(.red)

                            Button("Retry") {
                                Task {
                                    await viewModel.fetchCustomer()
                                }
                            }
                            .buttonStyle(.borderedProminent)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()

                    } else if viewModel.customer != nil {

                        // Account Summary
                        Text("My Accounts")
                            .font(.title2)
                            .fontWeight(.bold)

                        ForEach(accounts) { account in

                            VStack(alignment: .leading, spacing: 12) {

                                Text(account.accountType)
                                    .font(.headline)

                                Text(account.maskedNumber)
                                    .foregroundColor(.secondary)

                                Divider()

                                HStack {

                                    Text("Available Balance")

                                    Spacer()

                                    Text(account.balance)
                                        .fontWeight(.bold)
                                }
                            }
                            .padding()
                            .background(Color.blue.opacity(0.08))
                            .cornerRadius(12)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("My Banking")
            .task {
                await viewModel.fetchCustomer()
            }
        }
    }
}

#Preview {
    HomeView(
        viewModel: HomeViewModel(
            fetchCustomerUseCase: FetchCustomerUseCase(
                customerRepository: UserRepository(
                    networkManager: NetworkManager()
                )
            )
        )
    )
}
