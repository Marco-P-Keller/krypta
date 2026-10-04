import XCTest

/// Rohbilder für die App-Store-Screenshots (ios-native/Tools/StoreScreenshots).
///
/// Läuft nur, wenn `KRYPTA_SHOTS` gesetzt ist (Ordner für die PNGs), sonst
/// wird übersprungen. Sprache aus `STORE_LANG` (`de` oder `en`). Inhalte aus
/// dem Demo-Modus `-KryptaStore`: nur ausgedachte Personen, kein Netz.
final class StoreScreenshotsUITests: XCTestCase {
    private var dir: URL!
    private var lang = "de"

    override func setUpWithError() throws {
        continueAfterFailure = false
        let env = ProcessInfo.processInfo.environment
        guard let path = env["KRYPTA_SHOTS"] else { throw XCTSkip("KRYPTA_SHOTS nicht gesetzt") }
        dir = URL(fileURLWithPath: path)
        lang = env["STORE_LANG"] ?? "de"
    }

    private func shot(_ name: String) {
        sleep(1)
        let file = dir.appendingPathComponent("\(lang)-\(name).png")
        try? XCUIScreen.main.screenshot().pngRepresentation.write(to: file)
    }

    private func launchDemo() -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(\(lang))", "-AppleLocale", lang == "de" ? "de_CH" : "en_US",
                               "-KryptaDemo", "-KryptaStore", "-shield.off", "YES"]
        app.launch()
        XCTAssertTrue(app.staticTexts["Sarah"].firstMatch.waitForExistence(timeout: 90))
        sleep(2)
        return app
    }

    /// Chatliste, Chat, Optionen, Kontakt mit Sicherheitsnummer.
    func testConversationScenes() {
        let app = launchDemo()
        shot("list")

        app.staticTexts["Lena"].firstMatch.tap()
        XCTAssertTrue(app.textFields["composer.field"].waitForExistence(timeout: 10))
        sleep(2)
        shot("chat")

        app.buttons["composer.options"].tap()
        sleep(1)
        shot("options")
        app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.12)).tap()

        app.buttons["conversation.info"].tap()
        sleep(1)
        shot("contact")
    }

    /// Einstellungen und „So schützt Krypta dich".
    func testSettingsScenes() {
        let app = launchDemo()
        app.buttons["chats.settings"].tap()
        sleep(1)
        shot("settings")
        let security = app.buttons["settings.security"]
        for _ in 0..<6 where !security.isHittable { app.swipeUp() }
        security.tap()
        sleep(1)
        shot("security")
    }

    /// Der eigene QR-Code zum Hinzufügen.
    func testQRScene() {
        let app = launchDemo()
        app.buttons["chats.new"].tap()
        let showCode = app.buttons["newchat.mycode"]
        XCTAssertTrue(showCode.waitForExistence(timeout: 5))
        showCode.tap()
        sleep(1)
        shot("qr")
    }

    /// Der Rechner: echte Einrichtung mit Tarnung, dann sperren.
    func testCalculatorScene() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(\(lang))", "-KryptaOffline", "-KryptaReset"]
        app.launch()
        app.buttons["onboarding.continue"].tap()
        XCTAssertTrue(app.buttons["onboarding.vanish.continue"].waitForExistence(timeout: 5))
        app.buttons["onboarding.vanish.continue"].tap()
        XCTAssertTrue(app.buttons["onboarding.disguise.yes"].waitForExistence(timeout: 5))
        app.buttons["onboarding.disguise.yes"].tap()
        for code in ["258025", "258025", "913791", "913791"] {
            let field = app.textFields["passcode.field"]
            XCTAssertTrue(field.waitForExistence(timeout: 5))
            field.typeText(code)
            sleep(1)
        }
        XCTAssertTrue(app.buttons["onboarding.biometrics.skip"].waitForExistence(timeout: 5))
        app.buttons["onboarding.biometrics.skip"].tap()
        XCTAssertTrue(app.buttons["onboarding.notifications.skip"].waitForExistence(timeout: 5))
        app.buttons["onboarding.notifications.skip"].tap()
        XCTAssertTrue(app.navigationBars["Chats"].waitForExistence(timeout: 30))

        XCUIDevice.shared.press(.home)
        sleep(2)
        app.activate()
        XCTAssertTrue(app.staticTexts["calculator.display"].waitForExistence(timeout: 5))
        let times = lang == "de" ? "Mal" : "Multiply"
        let equals = lang == "de" ? "Ist gleich" : "Equals"
        for key in ["1", "2", "4", "8", times, "1", "2", equals] { app.buttons[key].tap() }
        sleep(1)
        shot("calc")
    }
}
