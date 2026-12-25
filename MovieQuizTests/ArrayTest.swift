//
//  ArrayTest.swift
//  ArrayTest
//
//  Created by Raisa Wr on 02.12.2026.
//

import XCTest
@testable import MovieQuiz


class ArrayTest: XCTestCase {
    func testGetValueInRange() throws {
        //Given
        let array = [1, 1, 2, 3, 5]
        //When
        let value = array[safe: 2]
        //Then
        XCTAssertNotNil(value)
        XCTAssertEqual(value, 2)
    }
    func testGetValueNotInRange() throws {
        //Given
        let array = [1, 3, 2, 3, 5]
        //When
        let value = array[safe: 261]
        //Then
        XCTAssertNil(value)
    }

}
