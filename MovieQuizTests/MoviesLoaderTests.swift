//
//  MoviesLoaderTests.swift
//  MoviesLoaderTests
//
//  Created by Raisa Wr on 03.12.2026.
//

import XCTest
@testable import MovieQuiz

class MoviesLoaderTests: XCTestCase {
    func testSuccessLoading() throws {
        //Given
        let loader = MoviesLoader()
        //When
        let expectation = expectation(description: "Loading expectation")
        loader.loadMovies { result in
            //Then
            switch result {
            case .success(_):
                expectation.fulfill()
            case .failure(_):
                XCTFail("Unexpected failure")
                expectation.fulfill()
            }
        }
        waitForExpectations(timeout: 5)
    }
}
