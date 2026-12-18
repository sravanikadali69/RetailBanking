//
//  CardsView.swift
//  RetailBanking
//
//  Created by Sravani Kadali on 18/12/26.
//


import SwiftUI

struct CardsView: View {

    var body: some View {

        NavigationStack {

            VStack(spacing: 15) {

                Image(systemName: "creditcard")
                    .font(.system(size: 50))
                    .foregroundColor(.blue)

                Text("My Cards")
                    .font(.title)
                    .fontWeight(.bold)

                Text("Your cards will appear here.")
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .navigationTitle("Cards")
        }
    }
}

#Preview {
    CardsView()
}
