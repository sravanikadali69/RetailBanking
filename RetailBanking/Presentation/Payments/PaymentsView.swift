//
//  PaymentsView.swift
//  RetailBanking
//
//  Created by Sravani Kadali on 18/12/26.
//


import SwiftUI

struct PaymentsView: View {

    var body: some View {

        NavigationStack {

            VStack(spacing: 15) {

                Image(systemName: "arrow.left.arrow.right")
                    .font(.system(size: 50))
                    .foregroundColor(.blue)

                Text("Payments")
                    .font(.title)
                    .fontWeight(.bold)

                Text("Payment functionality coming soon.")
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .navigationTitle("Payments")
        }
    }
}

#Preview {
    PaymentsView()
}

