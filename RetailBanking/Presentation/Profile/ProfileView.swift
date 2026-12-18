
import SwiftUI

struct ProfileView: View {

    @ObservedObject var viewModel: HomeViewModel
    var onLogout: () -> Void = {}

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                Image(systemName: "person.circle.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)

                if let customer = viewModel.customer {

                    profileRow(title: "Name", value: customer.name)

                    profileRow(title: "Username", value: customer.username)

                    profileRow(title: "Email", value: customer.email)

                } else if viewModel.isLoading {

                    ProgressView("Loading profile...")

                } else {

                    Text("Profile details unavailable")
                        .foregroundColor(.secondary)
                }

                Spacer()

                Button(action: onLogout) {
                    Text("Logout")
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(10)
                }
            }
            .padding()
            .navigationTitle("Profile")
        }
    }

    private func profileRow(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)

            Text(value)
                .font(.headline)

            Divider()
        }
    }
}

