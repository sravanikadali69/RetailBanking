//
//  BankAccount.swift
//  RetailBanking
//
//  Created by Sravani Kadali on 17/12/26.
//

import Foundation

struct BankAccount: Identifiable {

    let id = UUID()
    let accountType: String
    let maskedNumber: String
    let balance: String
}
