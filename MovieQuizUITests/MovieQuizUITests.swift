//
//  MovieQuizUITests.swift
//  MovieQuizUITests
//
//  Created by Raisa Wr on 08.12.2026.
//

import XCTest

final class MovieQuizUITests: XCTestCase {
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        try super.setUpWithError()
        app = XCUIApplication()
        app.launch()
        continueAfterFailure = false
    }
    
    override func tearDownWithError() throws {
        try super.tearDownWithError()
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        app.terminate()
        app = nil
    }
    
    func testYesButton() {
        let firstPoster = app.images["Poster"]
        let firstPosterData = firstPoster.screenshot().pngRepresentation
        app.buttons["Yes"].tap();
        sleep(3)
        let secondPoster = app.images["Poster"];
        let secondPosterData = secondPoster.screenshot().pngRepresentation
        
        XCTAssertNotEqual(firstPosterData, secondPosterData)
        XCTAssertFalse(firstPoster == secondPoster)
        XCTAssertTrue(firstPoster.exists)
        XCTAssertTrue(secondPoster.exists)
    }
    
    func testNoButton() {
        sleep(3)
        
        let firstPoster = app.images["Poster"]
        let firstPosterData = firstPoster.screenshot().pngRepresentation
        
        app.buttons["No"].tap();
        sleep(3)
        
        let secondPoster = app.images["Poster"]
        let secondPosterData = secondPoster.screenshot().pngRepresentation
        
        let indexLabel = app.staticTexts["Index"]
        
        XCTAssertNotEqual(firstPosterData, secondPosterData)
        XCTAssertEqual(indexLabel.label, "2/10")
    }
        

    func testGameFinish() {
        // Arrange — находим кнопку ответа
        let noButton = app.buttons["No"]

        XCTAssertTrue(
            noButton.waitForExistence(timeout: 10),
            "Кнопка No не появилась"
        )

        // Act — отвечаем на все 10 вопросов
        for _ in 1...10 {
            noButton.tap()

            // Ждём, пока закончится обработка ответа
            sleep(2)
        }

        // Assert — проверяем появление алерта
        let alert = app.alerts["Этот раунд окончен!"]

        XCTAssertTrue(
            alert.waitForExistence(timeout: 10),
            "Алерт с результатами игры не появился"
        )

        // Проверяем заголовок
        XCTAssertEqual(
            alert.label,
            "Этот раунд окончен!",
            "Неверный заголовок алерта"
        )

        // Проверяем текст кнопки
        let restartButton = alert.buttons["Сыграть ещё раз"]

        XCTAssertTrue(
            restartButton.exists,
            "Кнопка «Сыграть ещё раз» не появилась"
        )
    }

    
        func testAlertDismiss() {
            for _ in 1...10 {
                let noButton = app.buttons["No"]
                XCTAssertTrue(noButton.waitForExistence(timeout: 5), "Кнопка No не появилась")
                noButton.tap()
            }
            
            let alert = app.alerts["Этот раунд окончен!"]
            XCTAssertTrue(alert.waitForExistence(timeout: 5), "Алерт не появился")
            
            
            let dismissButton = alert.buttons.firstMatch
            XCTAssertTrue(dismissButton.waitForExistence(timeout: 5), "Кнопка в алерте не найдена")
            dismissButton.tap()
            
            
            let alertGone = XCTNSPredicateExpectation(
                predicate: NSPredicate(format: "exists == false"),
                object: alert
            )
            XCTAssertEqual(XCTWaiter().wait(for: [alertGone], timeout: 5), .completed, "Алерт не исчез")
            
            
            let indexLabel = app.staticTexts["Index"]
            XCTAssertTrue(indexLabel.waitForExistence(timeout: 5), "Текст Index не появился")
            XCTAssertTrue(indexLabel.label == "1/10")
        }
    }
    


