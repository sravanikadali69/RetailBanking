//
//  MockAccountData.swift
//  RetailBanking
//
//  Created by Sravani Kadali on 17/12/26.
//

import Foundation

struct MockAccountData {

    static let accounts = [
        BankAccount(
            accountType: "Current Account",
            maskedNumber: "**** 1234",
            balance: "£5,250.00"
        ),

        BankAccount(
            accountType: "Savings Account",
            maskedNumber: "**** 5678",
            balance: "£12,750.00"
        ),

        BankAccount(
            accountType: "Credit Card",
            maskedNumber: "**** 9012",
            balance: "£1,200.00"
        )
    ]
}
