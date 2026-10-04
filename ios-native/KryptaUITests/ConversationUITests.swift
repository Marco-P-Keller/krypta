import XCTest

/// Der Chat im Demo-Modus (zweiter Messenger im selben Prozess, kein Netz).
final class ConversationUITests: XCTestCase {
    private func shot(_ name: String) {
        let attachment = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
        if let dir = ProcessInfo.processInfo.environment["KRYPTA_SHOTS"] {
            try? XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: dir).appendingPathComponent("\(name).png"))
        }
    }

    /// Eine Kontaktanfrage lässt sich mit einem sichtbaren Knopf annehmen.
    func testAcceptRequest() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(de)", "-KryptaDemo", "-shield.off", "YES"]
        app.launch()

        let requests = app.staticTexts["Kontaktanfragen"].firstMatch
        XCTAssertTrue(requests.waitForExistence(timeout: 20))
        requests.tap()

        let accept = app.buttons["request.accept"].firstMatch
        XCTAssertTrue(accept.waitForExistence(timeout: 5))
        shot("30-request")
        accept.tap()

        XCTAssertTrue(app.staticTexts["Keine Anfragen"].waitForExistence(timeout: 5))
        app.navigationBars.buttons.element(boundBy: 0).tap()
        XCTAssertFalse(app.staticTexts["Kontaktanfragen"].waitForExistence(timeout: 2))
        shot("31-accepted")
    }

    func testDemoConversation() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(de)", "-KryptaDemo"]
        app.launch()

        let lena = app.staticTexts["Lena"].firstMatch
        XCTAssertTrue(lena.waitForExistence(timeout: 20))
        sleep(1)
        shot("20-chats")

        lena.tap()
        XCTAssertTrue(app.textFields["composer.field"].waitForExistence(timeout: 5))
        sleep(1)
        shot("21-conversation")

        // Passwort-Nachricht entsperren.
        app.buttons["Kontakt: Geschützte Nachricht"].tap()
        let field = app.secureTextFields["Passwort"]
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.typeText("blau")
        app.buttons["Entsperren"].tap()
        XCTAssertTrue(app.descendants(matching: .any)["Kontakt: Der Code für die Tür"].waitForExistence(timeout: 5))

        // Schreiben mit Option.
        app.buttons["Nachrichtenoptionen"].tap()
        app.buttons["Nach dem Ansehen löschen"].tap()
        let composer = app.textFields["composer.field"]
        composer.tap()
        composer.typeText("Bis gleich!")
        sleep(1)
        shot("22-composer")
        app.buttons["composer.send"].tap()
        sleep(2)
        shot("23-sent")

        app.buttons["Kontaktinfo für Lena"].tap()
        sleep(1)
        shot("24-contact")
    }

    /// Melden (Guideline 1.2): aus einer Nachricht und von der Kontaktseite.
    /// Im Simulator gibt es keine Mail-App; dann zeigt Krypta die Adresse.
    func testReportMessageAndContact() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(de)", "-KryptaDemo", "-shield.off", "YES"]
        app.launch()

        let lena = app.staticTexts["Lena"].firstMatch
        XCTAssertTrue(lena.waitForExistence(timeout: 20))
        lena.tap()

        let message = app.descendants(matching: .any)["Kontakt: Hey! Hast du die neue Version schon ausprobiert?"].firstMatch
        XCTAssertTrue(message.waitForExistence(timeout: 5))
        message.press(forDuration: 1.2)
        let report = app.buttons["Melden"].firstMatch
        XCTAssertTrue(report.waitForExistence(timeout: 5))
        report.tap()

        XCTAssertTrue(app.staticTexts["Lena melden?"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["Melden und blockieren"].exists)
        shot("40-report-message")
        app.buttons["Nur melden"].tap()

        // Ohne Mail-App: Adresse zum Abschreiben, nichts geht verloren.
        let noMail = app.staticTexts["Keine Mail-App gefunden"]
        if noMail.waitForExistence(timeout: 5) {
            shot("41-report-no-mail")
            app.buttons["OK"].tap()
        }

        app.buttons["Kontaktinfo für Lena"].tap()
        let reportContact = app.buttons["contact.report"]
        // Ganz unten in der Liste: erst hinscrollen.
        for _ in 0..<6 where !reportContact.exists { app.swipeUp() }
        XCTAssertTrue(reportContact.waitForExistence(timeout: 5))
        reportContact.tap()
        XCTAssertTrue(app.staticTexts["Lena melden?"].waitForExistence(timeout: 5))
        shot("42-report-contact")
    }
}
