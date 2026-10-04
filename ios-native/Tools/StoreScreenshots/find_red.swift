// Findet die Mitte des roten Notfallknopfs in einem Rohbild (für den Ring
// auf dem Notfall-Screenshot). Ausgabe: "x y" in Pixeln des Rohbilds.
//   swift find_red.swift <bild.png>
import CoreGraphics
import Foundation
import ImageIO

let url = URL(fileURLWithPath: CommandLine.arguments[1])
guard let src = CGImageSourceCreateWithURL(url as CFURL, nil),
      let image = CGImageSourceCreateImageAtIndex(src, 0, nil) else { exit(1) }
let w = image.width, h = image.height
var pixels = [UInt8](repeating: 0, count: w * h * 4)
let ctx = CGContext(data: &pixels, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4,
                    space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
ctx.draw(image, in: CGRect(x: 0, y: 0, width: w, height: h))
var sx = 0, sy = 0, n = 0
// Nur die rechte Hälfte: dort sitzt der Knopf; Avatare links sind auch rot.
for y in 0..<h {
    for x in (w / 2)..<w {
        let i = (y * w + x) * 4
        let r = Int(pixels[i]), g = Int(pixels[i + 1]), b = Int(pixels[i + 2])
        if r > 200 && g < 90 && b < 90 { sx += x; sy += y; n += 1 }
    }
}
guard n > 500 else { print("none"); exit(0) }
print(sx / n, sy / n)
