//
//  ContentView.swift
//  RetailBanking
//
//  Created by Sravani Kadali on 17/12/26.
//


import SwiftUI

struct ContentView: View {

    @State private var showSplash = true

    @StateObject private var loginViewModel = LoginViewModel()
    @StateObject private var homeViewModel = HomeViewModel(fetchCustomerUseCase: FetchCustomerUseCase(customerRepository: UserRepository(networkManager: NetworkManager())))

    var body: some View {

        Group {

            if showSplash {

                SplashView()

            } else if
                loginViewModel.isLoggedIn {
                
                TabView {
                    HomeView(viewModel: homeViewModel)
                        .tabItem {
                            Label("Home", systemImage: "house.fill")
                        }
                    PaymentsView().tabItem {
                        Label("Payments", systemImage: "creditcard.fill")
                    }
                    CardsView().tabItem {
                        Label("Cards", systemImage: "creditcard.fill")
                    }
                    ProfileView(viewModel: homeViewModel) {
                        homeViewModel.clearCustomer()
                        loginViewModel.logout()
                    }
                    .tabItem {
                        Label("Profile", systemImage: "person")
                    }
                }

                

            } else {

                LoginView(viewModel: loginViewModel)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                showSplash = false
            }
        }
    }
}
#Preview {
    ContentView()
}
