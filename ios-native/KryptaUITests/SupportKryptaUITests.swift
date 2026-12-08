import XCTest

/// Einstellungen: „Krypta weiterempfehlen“, „Krypta bewerten“ und
/// „Krypta unterstützen“ mit den drei Trinkgeldern aus der
/// StoreKit-Testkonfiguration (Tools/StoreKit/Tips.storekit). Ist
/// `KRYPTA_SHOTS` gesetzt, legt der Test Bilder ab (Prüfbild für die
/// In-App-Käufe in App Store Connect).
final class SupportKryptaUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    private func element(_ app: XCUIApplication, _ id: String) -> XCUIElement {
        app.descendants(matching: .any).matching(identifier: id).firstMatch
    }

    private func shot(_ name: String, lang: String) {
        guard let path = ProcessInfo.processInfo.environment["KRYPTA_SHOTS"] else { return }
        sleep(1)
        let file = URL(fileURLWithPath: path).appendingPathComponent("\(lang)-\(name).png")
        try? XCUIScreen.main.screenshot().pngRepresentation.write(to: file)
    }

    func testSupportRowsAndTips() {
        let lang = ProcessInfo.processInfo.environment["STORE_LANG"] ?? "de"
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(\(lang))", "-AppleLocale", lang == "de" ? "de_CH" : "en_US",
                               "-KryptaDemo", "-KryptaStore", "-shield.off", "YES"]
        app.launch()
        XCTAssertTrue(app.buttons["chats.settings"].waitForExistence(timeout: 90))
        app.buttons["chats.settings"].tap()

        let tip = element(app, "settings.tip")
        var swipes = 0
        while !(tip.exists && tip.isHittable) && swipes < 8 {
            app.swipeUp()
            swipes += 1
        }
        XCTAssertTrue(tip.isHittable)
        XCTAssertTrue(element(app, "settings.recommend").exists)
        XCTAssertTrue(element(app, "settings.rate").exists)
        shot("settings-support", lang: lang)

        tip.tap()
        _ = element(app, "tip.com.calcchat.ww.tip.small").waitForExistence(timeout: 30)
        shot("tips-raw", lang: lang)
        let ids = ["com.calcchat.ww.tip.small", "com.calcchat.ww.tip.coffee", "com.calcchat.ww.tip.large"]
        XCTAssertTrue(element(app, "tip.\(ids[0])").waitForExistence(timeout: 30))
        for id in ids { XCTAssertTrue(element(app, "tip.\(id)").exists, id) }
        shot("tips", lang: lang)
    }
}
