//
//  SpalshView.swift
//  RetailBanking
//
//  Created by Sravani Kadali on 17/12/26.
//


import SwiftUI

struct SplashView: View {

    var body: some View {
        VStack(spacing: 20) {

            Image(systemName: "apple.logo")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(.black)

            Text("My Banking")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Banking made simple")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
    }
}

#Preview {
    SplashView()
}

