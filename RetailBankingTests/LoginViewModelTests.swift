//
//  LoginViewModelTests.swift
//  RetailBankingTests
//
//  Created by Sravani Kadali on 18/12/26.
//

import XCTest
@testable import RetailBanking
final class LoginViewModelTests: XCTestCase {

    func testLoginWithValidCredentials() {
        let viewModel = LoginViewModel()
        viewModel.username = "admin"
        viewModel.password = "password"
        viewModel.login()
        XCTAssertTrue(viewModel.isLoggedIn)
        XCTAssertNil(viewModel.errorMessage)
    }
    
    func testLoginWithInvalidCredentials() {
            
            let viewModel = LoginViewModel()
            viewModel.username = "wronguser"
            viewModel.password = "wrongpassword"

            viewModel.login()

            XCTAssertFalse(viewModel.isLoggedIn)
            XCTAssertEqual(
                viewModel.errorMessage,
                "Invalid credentials"
            )
        }
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }

}
