#if DEBUG
import Foundation
import KryptaCore
import KryptaMessenger
import UIKit

/// Nur in Debug-Builds: die App gegen einen Server im Speicher, mit einem
/// zweiten, echten Messenger im selben Prozess als Gesprächspartnerin.
///
/// Start mit dem Argument `-KryptaDemo`. Nichts davon berührt Firebase,
/// den Schlüsselbund oder die Platte.
@MainActor
enum DemoMode {
    static var isActive: Bool { ProcessInfo.processInfo.arguments.contains("-KryptaDemo") }

    /// Die echte App, aber gegen einen Server im Speicher (UI-Tests).
    static var isOffline: Bool { ProcessInfo.processInfo.arguments.contains("-KryptaOffline") }

    /// `-KryptaStore` (mit `-KryptaDemo`): eine volle Chatliste für die
    /// App-Store-Bilder (ios-native/Tools/StoreScreenshots), auf Deutsch
    /// oder Englisch je nach Systemsprache.
    static var isStore: Bool { ProcessInfo.processInfo.arguments.contains("-KryptaStore") }

    /// `-KryptaSeedFlutter <pfad>`: vor dem Start einen Flutter-Speicher
    /// anlegen (flutter_store.json aus test/interop) und alles Native
    /// löschen — so, als käme das Update gerade aus dem App Store.
    static func seedFlutterStoreIfRequested() {
        let args = ProcessInfo.processInfo.arguments
        // `-KryptaReset`: frisch wie nach der Installation (UI-Tests).
        if args.contains("-KryptaReset") {
            try? FileVault().wipe()
            Keychain.wipe()
            NotificationIndexStore.delete()
            UserDefaults.standard.removeObject(forKey: "AppleLanguages")
        }
        guard let i = args.firstIndex(of: "-KryptaSeedFlutter"), i + 1 < args.count,
              let data = try? Data(contentsOf: URL(fileURLWithPath: args[i + 1])),
              let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              var secrets = json["secrets"] as? [String: String],
              let files = json["files"] as? [String: String] else { return }
        try? FileVault().wipe()
        Keychain.wipe()
        // Die Codes im Testspeicher sind Attrappen; ohne sie öffnet die App direkt.
        UserDefaults.standard.removeObject(forKey: "AppleLanguages")
        for key in ["krypta_code_secret", "krypta_code_delete", "krypta_vault_hash", "krypta_vault_enabled", "krypta_cfg_biometric", "krypta_cfg_language"] {
            secrets.removeValue(forKey: key)
        }
        secrets["krypta_cfg_calculator_lock"] = "false"
        FlutterMigration.seedForTesting(secrets: secrets, files: files.compactMapValues { Data(base64Encoded: $0) })
    }

    /// Hält die Gegenseite am Leben.
    private static var peers: [MessengerEngine] = []

    static func makeEngine() async -> MessengerEngine {
        if isStore { return await makeStoreEngine() }
        let relay = MemoryRelay()
        let blobs = MemoryBlobStore()
        let config = EngineConfig(ackJitter: 0...0, announceTimeout: 1, tick: 1)
        let me = MessengerEngine(userId: "demoUserMe00000000001", identity: .generate(), relay: relay, vault: MemoryVault(), blobs: blobs, config: config)
        let lena = MessengerEngine(userId: "demoLena000000000002", identity: .generate(), relay: relay, vault: MemoryVault(), blobs: blobs, config: config)
        let jonas = MessengerEngine(userId: "demoJonas00000000003", identity: .generate(), relay: relay, vault: MemoryVault(), blobs: blobs, config: config)
        peers = [lena, jonas]
        await me.start()
        await lena.start()
        await jonas.start()

        // Lena ist per QR verbunden (sofort fest und verifiziert).
        _ = await me.addContact(qr: lena.myQRPayload)
        await wait { lena.contact(me.userId)?.requestState == .established }
        guard let myChat = me.chat(forContact: lena.userId), let lenaChat = lena.chat(forContact: me.userId) else { return me }
        me.rename(chatId: myChat.id, to: "Lena")

        await lena.send(chatId: lenaChat.id, text: "Hey! Hast du die neue Version schon ausprobiert?")
        await wait { me.messages(in: myChat.id).count == 1 }
        await me.send(chatId: myChat.id, text: "Gerade eben. Sieht jetzt aus wie eine echte iPhone-App 😄")
        await me.send(chatId: myChat.id, text: "Und rechnet immer noch als Tarnung.")
        await lena.send(chatId: lenaChat.id, text: "Perfekt. Die Adresse schicke ich dir mit Löschfrist:", options: .plain)
        await lena.send(chatId: lenaChat.id, text: "Lindenstraße 12, 3. Stock", options: SendOptions(selfDestruct: 3600))
        await lena.send(chatId: lenaChat.id, text: "Der Code für die Tür", options: SendOptions(password: "blau"))
        await lena.send(chatId: lenaChat.id, text: "Nur einmal lesen 🤫", options: SendOptions(oneTime: true))
        await wait { me.messages(in: myChat.id).count >= 7 }

        // Jonas hat angefragt, aber noch keine Antwort.
        _ = await jonas.addContact(id: me.userId)
        await wait { !me.incomingRequests.isEmpty }
        return me
    }

    /// Die Szene für die App-Store-Bilder: sechs Chats, eine Gruppe, eine
    /// Anfrage. Gesendet wird in umgekehrter Reihenfolge der Liste (der
    /// zuletzt aktive Chat steht oben).
    private static func makeStoreEngine() async -> MessengerEngine {
        let german = (Locale.preferredLanguages.first ?? "de").hasPrefix("de")
        func t(_ de: String, _ en: String) -> String { german ? de : en }
        let relay = MemoryRelay()
        let blobs = MemoryBlobStore()
        let config = EngineConfig(ackJitter: 0...0, announceTimeout: 1, tick: 1)
        func engine(_ id: String) -> MessengerEngine {
            MessengerEngine(userId: id, identity: .generate(), relay: relay, vault: MemoryVault(), blobs: blobs, config: config)
        }
        let me = engine("demoUserMe00000000001")
        let doctor = engine("demoDoctor0000000004")
        let leo = engine("demoLeo0000000000005")
        let mom = engine("demoMom0000000000006")
        let lena = engine("demoLena000000000002")
        let sarah = engine("demoSarah00000000007")
        let jonas = engine("demoJonas00000000003")
        peers = [doctor, leo, mom, lena, sarah, jonas]
        await me.start()
        for peer in peers { await peer.start() }

        func count(_ chatId: String) -> Int { me.messages(in: chatId).count }
        /// Per QR verbinden (sofort fest und verifiziert) und benennen.
        func connect(_ peer: MessengerEngine, as name: String) async -> (mine: String, theirs: String)? {
            _ = await me.addContact(qr: peer.myQRPayload)
            await wait { peer.contact(me.userId)?.requestState == .established }
            guard let mine = me.chat(forContact: peer.userId), let theirs = peer.chat(forContact: me.userId) else { return nil }
            me.rename(chatId: mine.id, to: name)
            return (mine.id, theirs.id)
        }

        if let c = await connect(doctor, as: t("Dr. Weber", "Dr. Patel")) {
            await doctor.send(chatId: c.theirs, text: t("Ihre Ergebnisse sind da. Alles in Ordnung, wir sprechen am Freitag.",
                                                        "Your results are in. All good, let's talk on Friday."))
            await wait { count(c.mine) >= 1 }
        }
        if let c = await connect(leo, as: t("Leo · Arbeit", "Leo · Work")) {
            await leo.send(chatId: c.theirs, text: t("Der Entwurf ist drin. Bitte nicht weiterleiten.", "The draft is in. Please don't forward it."))
            await wait { count(c.mine) >= 1 }
        }
        if let c = await connect(mom, as: t("Mama", "Mom")) {
            await me.send(chatId: c.mine, text: t("Bin gut angekommen ✈️", "Landed safely ✈️"))
            await mom.send(chatId: c.theirs, text: t("Schön! Ruf mich heute Abend an ❤️", "Great! Call me tonight ❤️"))
            await wait { count(c.mine) >= 2 }
        }
        let lenaChat = await connect(lena, as: "Lena")
        let sarahChat = await connect(sarah, as: "Sarah")

        // Gruppe: Lena lädt mich und Sarah ein.
        _ = await lena.addContact(qr: sarah.myQRPayload)
        await wait { sarah.contact(lena.userId)?.requestState == .established }
        if let group = await lena.createGroup(name: t("Wandergruppe ⛰️", "Hiking crew ⛰️"), memberIds: [me.userId, sarah.userId]) {
            await wait { me.chats.contains { $0.isGroup } && sarah.chats.contains { $0.isGroup } }
            await lena.send(chatId: group, text: t("Samstag 8 Uhr am Parkplatz?", "Saturday 8 am at the parking lot?"))
            if let theirs = sarah.chats.first(where: { $0.isGroup })?.id {
                await sarah.send(chatId: theirs, text: t("Bin dabei! 🥾", "I'm in! 🥾"))
            }
            await wait { (me.chats.first { $0.isGroup }).map { count($0.id) >= 3 } ?? false }
        }

        // Lena: der Chat für die Bilder.
        if let c = lenaChat {
            await lena.send(chatId: c.theirs, text: t("Bist du gut angekommen?", "Did you get there okay?"))
            await wait { count(c.mine) >= 1 }
            await me.send(chatId: c.mine, text: t("Ja! Der Ausblick ist unglaublich 😍", "Yes! The view is unreal 😍"))
            if let photo = storePhoto() { await me.sendAttachment(chatId: c.mine, photo) }
            await lena.send(chatId: c.theirs, text: t("Wow! Schick mir die Adresse, ich komme morgen nach.", "Wow! Send me the address, I'll join tomorrow."))
            await wait { count(c.mine) >= 4 }
            await me.send(chatId: c.mine, text: t("Seestrasse 14, Zimmer 214", "14 Lake Road, room 214"), options: SendOptions(selfDestruct: 3600))
            await lena.send(chatId: c.theirs, text: t("Der Code für die Garage", "The garage code"), options: SendOptions(password: "blau"))
            await wait { count(c.mine) >= 6 }
            await lena.send(chatId: c.theirs, text: t("Nur einmal lesen 🤫", "Read once 🤫"), options: SendOptions(oneTime: true))
            await wait { count(c.mine) >= 7 }
        }

        // Sarah zuletzt: steht oben, zwei ungelesen.
        if let c = sarahChat {
            await sarah.send(chatId: c.theirs, text: t("Heute Abend noch dabei? 🍷", "Still on for tonight? 🍷"))
            await sarah.send(chatId: c.theirs, text: t("Ich reserviere für 20 Uhr.", "I'll book a table for 8."))
            await wait { count(c.mine) >= 2 }
        }

        // Jonas hat angefragt, aber noch keine Antwort.
        _ = await jonas.addContact(id: me.userId)
        await wait { !me.incomingRequests.isEmpty }
        return me
    }

    /// Ein gezeichnetes Urlaubsfoto (Sonnenuntergang am See), damit die
    /// App-Store-Bilder kein fremdes Foto brauchen.
    private static func storePhoto() -> OutgoingAttachment? {
        let size = CGSize(width: 1200, height: 900)
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        let image = UIGraphicsImageRenderer(size: size, format: format).image { ctx in
            let cg = ctx.cgContext
            let space = CGColorSpaceCreateDeviceRGB()
            func color(_ hex: UInt32) -> CGColor {
                UIColor(red: CGFloat((hex >> 16) & 0xFF) / 255, green: CGFloat((hex >> 8) & 0xFF) / 255, blue: CGFloat(hex & 0xFF) / 255, alpha: 1).cgColor
            }
            let sky = CGGradient(colorsSpace: space, colors: [color(0x2B1B5A), color(0xC44D6B), color(0xFF9A5A), color(0xFFD27A)] as CFArray, locations: [0, 0.45, 0.75, 1])!
            cg.drawLinearGradient(sky, start: .zero, end: CGPoint(x: 0, y: 560), options: [])
            cg.setFillColor(color(0xFFE6A8))
            cg.fillEllipse(in: CGRect(x: 520, y: 380, width: 170, height: 170))
            func ridge(_ points: [CGPoint], _ hex: UInt32) {
                cg.setFillColor(color(hex))
                cg.move(to: CGPoint(x: 0, y: 600))
                for p in points { cg.addLine(to: p) }
                cg.addLine(to: CGPoint(x: 1200, y: 600))
                cg.closePath()
                cg.fillPath()
            }
            ridge([CGPoint(x: 0, y: 420), CGPoint(x: 220, y: 300), CGPoint(x: 420, y: 430), CGPoint(x: 640, y: 260), CGPoint(x: 900, y: 420), CGPoint(x: 1200, y: 330)], 0x5B2E5E)
            ridge([CGPoint(x: 0, y: 500), CGPoint(x: 300, y: 400), CGPoint(x: 560, y: 520), CGPoint(x: 820, y: 410), CGPoint(x: 1200, y: 520)], 0x351B45)
            let lake = CGGradient(colorsSpace: space, colors: [color(0xE88A6A), color(0x6B3A6E), color(0x1E1236)] as CFArray, locations: [0, 0.4, 1])!
            cg.saveGState()
            cg.clip(to: CGRect(x: 0, y: 600, width: 1200, height: 300))
            cg.drawLinearGradient(lake, start: CGPoint(x: 0, y: 600), end: CGPoint(x: 0, y: 900), options: [])
            cg.restoreGState()
            cg.setFillColor(UIColor(white: 1, alpha: 0.35).cgColor)
            for (i, w) in [260, 200, 150, 110, 70].enumerated() {
                cg.fill(CGRect(x: 605 - w / 2, y: 625 + i * 26, width: w, height: 6))
            }
        }
        guard let data = image.jpegData(compressionQuality: 0.85) else { return nil }
        let thumb = image.preparingThumbnail(of: CGSize(width: 120, height: 90))?.jpegData(compressionQuality: 0.6)
        return OutgoingAttachment(data: data, kind: .image, mime: "image/jpeg", width: 1200, height: 900, thumbnail: thumb)
    }

    private static func wait(_ condition: () -> Bool) async {
        for _ in 0..<100 where !condition() {
            try? await Task.sleep(for: .milliseconds(30))
        }
    }
}
#endif
