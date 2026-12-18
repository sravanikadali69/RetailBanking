//
//  LoginView.swift
//  RetailBanking
//
//  Created by Sravani Kadali on 17/12/26.
//


import SwiftUI

struct LoginView: View {

    @ObservedObject var viewModel: LoginViewModel

    var body: some View {

        VStack(spacing: 25) {

            Spacer()

            // Banking Logo
            Image(systemName: "apple.logo")
                .resizable()
                .scaledToFit()
                .frame(width: 65, height: 65)
                .foregroundColor(.blue)

            Text("My Banking")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Login to your account")
                .foregroundColor(.secondary)

            // Username
            TextField("Username", text: $viewModel.username)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)

            // Password
            SecureField("Password", text: $viewModel.password)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)

            // Error Message
            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
                    .font(.footnote)
            }

            // Login Button
            Button {
                viewModel.login()
            } label: {
                Text("Login")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }

            Spacer()
        }
        .padding(25)
    }
}

#Preview {
    LoginView(viewModel: LoginViewModel())
}

