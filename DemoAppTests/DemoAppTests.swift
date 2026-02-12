import XCTest
@testable import DemoApp

final class DemoAppTests: XCTestCase {

    // MARK: - Setup & Teardown

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        try super.setUpWithError()
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        try super.tearDownWithError()
    }

    // MARK: - ViewController Tests

    func testViewControllerInitialization() throws {
        // Given
        let viewController = ViewController()

        // When
        viewController.loadViewIfNeeded()

        // Then
        XCTAssertNotNil(viewController.view)
        XCTAssertEqual(viewController.title, "Home")
    }

    func testViewControllerHasCorrectBackgroundColor() throws {
        // Given
        let viewController = ViewController()

        // When
        viewController.loadViewIfNeeded()

        // Then
        XCTAssertEqual(viewController.view.backgroundColor, .systemBackground)
    }

    // MARK: - Example Tests

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        XCTAssertTrue(true, "This test should always pass")
    }

    func testAddition() throws {
        // Given
        let a = 5
        let b = 3

        // When
        let result = a + b

        // Then
        XCTAssertEqual(result, 8, "5 + 3 should equal 8")
    }

    func testStringConcatenation() throws {
        // Given
        let firstName = "Demo"
        let lastName = "App"

        // When
        let fullName = "\(firstName) \(lastName)"

        // Then
        XCTAssertEqual(fullName, "Demo App", "String concatenation should work correctly")
    }

    // MARK: - Performance Tests

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        measure {
            // Put the code you want to measure the time of here.
            let _ = (0..<1000).map { $0 * 2 }
        }
    }
}
