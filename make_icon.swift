import Foundation
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers

let size = 1024
let colorSpace = CGColorSpaceCreateDeviceRGB()
let ctx = CGContext(
    data: nil, width: size, height: size,
    bitsPerComponent: 8, bytesPerRow: 0,
    space: colorSpace,
    bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue
)!

let rect = CGRect(x: 0, y: 0, width: size, height: size)

// 1. Deep Obsidian Matte Gradient Background
let bgColors = [
    CGColor(red: 0.11, green: 0.12, blue: 0.16, alpha: 1.0),
    CGColor(red: 0.04, green: 0.05, blue: 0.07, alpha: 1.0)
] as CFArray
let bgGrad = CGGradient(colorsSpace: colorSpace, colors: bgColors, locations: [0.0, 1.0])!
ctx.drawLinearGradient(bgGrad, start: CGPoint(x: 512, y: 1024), end: CGPoint(x: 512, y: 0), options: [])

// 2. Subtle Warm Gold Ambient Glow in Center
let glowColors = [
    CGColor(red: 0.89, green: 0.72, blue: 0.32, alpha: 0.22),
    CGColor(red: 0.89, green: 0.72, blue: 0.32, alpha: 0.0)
] as CFArray
let glowGrad = CGGradient(colorsSpace: colorSpace, colors: glowColors, locations: [0.0, 1.0])!
ctx.drawRadialGradient(glowGrad, startCenter: CGPoint(x: 512, y: 512), startRadius: 20, endCenter: CGPoint(x: 512, y: 512), endRadius: 460, options: [])

// 3. Inner Split-Flap Matte Card
let cardRect = CGRect(x: 112, y: 112, width: 800, height: 800)
let cardPath = CGPath(roundedRect: cardRect, cornerWidth: 150, cornerHeight: 150, transform: nil)
ctx.saveGState()
ctx.addPath(cardPath)
ctx.clip()
let cardColors = [
    CGColor(red: 0.16, green: 0.17, blue: 0.22, alpha: 1.0),
    CGColor(red: 0.08, green: 0.09, blue: 0.12, alpha: 1.0)
] as CFArray
let cardGrad = CGGradient(colorsSpace: colorSpace, colors: cardColors, locations: [0.0, 1.0])!
ctx.drawLinearGradient(cardGrad, start: CGPoint(x: 512, y: 912), end: CGPoint(x: 512, y: 112), options: [])
ctx.restoreGState()

// Hairline metallic card border
ctx.addPath(cardPath)
ctx.setStrokeColor(CGColor(red: 1, green: 1, blue: 1, alpha: 0.14))
ctx.setLineWidth(5)
ctx.strokePath()

// 4. Mechanical Split-Flap Crease & Side Hinges
ctx.setFillColor(CGColor(red: 0.01, green: 0.01, blue: 0.02, alpha: 0.95))
ctx.fill(CGRect(x: 112, y: 504, width: 800, height: 16))
ctx.setFillColor(CGColor(red: 1, green: 1, blue: 1, alpha: 0.28))
ctx.fill(CGRect(x: 126, y: 468, width: 16, height: 88))
ctx.fill(CGRect(x: 882, y: 468, width: 16, height: 88))

// 5. Brushed 24K Gold Chronograph Ring + Compass Star
let goldColors = [
    CGColor(red: 1.00, green: 0.96, blue: 0.80, alpha: 1.0),
    CGColor(red: 0.89, green: 0.71, blue: 0.29, alpha: 1.0),
    CGColor(red: 0.65, green: 0.46, blue: 0.11, alpha: 1.0),
    CGColor(red: 0.85, green: 0.66, blue: 0.25, alpha: 1.0)
] as CFArray
let goldGrad = CGGradient(colorsSpace: colorSpace, colors: goldColors, locations: [0.0, 0.35, 0.72, 1.0])!

// Outer precision ring
let ringPath = CGMutablePath()
ringPath.addEllipse(in: CGRect(x: 242, y: 242, width: 540, height: 540))
ctx.saveGState()
ctx.addPath(ringPath.copy(strokingWithWidth: 16, lineCap: .round, lineJoin: .round, miterLimit: 10))
ctx.clip()
ctx.drawLinearGradient(goldGrad, start: CGPoint(x: 512, y: 782), end: CGPoint(x: 512, y: 242), options: [])
ctx.restoreGState()

// 12 Subtle Watch Tick Marks
for i in 0..<12 {
    let ang = CGFloat(i) * (.pi / 6.0)
    let r1: CGFloat = (i % 3 == 0) ? 218 : 234
    let r2: CGFloat = 252
    ctx.setStrokeColor(CGColor(red: 0.92, green: 0.76, blue: 0.36, alpha: (i % 3 == 0) ? 0.95 : 0.45))
    ctx.setLineWidth((i % 3 == 0) ? 10 : 5)
    ctx.setLineCap(.round)
    ctx.move(to: CGPoint(x: 512 + cos(ang) * r1, y: 512 + sin(ang) * r1))
    ctx.addLine(to: CGPoint(x: 512 + cos(ang) * r2, y: 512 + sin(ang) * r2))
    ctx.strokePath()
}

// 4-Point Brushed Gold Sovereign Compass Star
let star = CGMutablePath()
let cx: CGFloat = 512, cy: CGFloat = 512, outer: CGFloat = 188, inner: CGFloat = 46
star.move(to: CGPoint(x: cx, y: cy + outer))
star.addLine(to: CGPoint(x: cx + inner, y: cy + inner))
star.addLine(to: CGPoint(x: cx + outer, y: cy))
star.addLine(to: CGPoint(x: cx + inner, y: cy - inner))
star.addLine(to: CGPoint(x: cx, y: cy - outer))
star.addLine(to: CGPoint(x: cx - inner, y: cy - inner))
star.addLine(to: CGPoint(x: cx - outer, y: cy))
star.addLine(to: CGPoint(x: cx - inner, y: cy + inner))
star.closeSubpath()

ctx.saveGState()
ctx.addPath(star)
ctx.clip()
ctx.drawLinearGradient(goldGrad, start: CGPoint(x: 512, y: 700), end: CGPoint(x: 512, y: 324), options: [])
ctx.restoreGState()

// Center Jewel Dot
ctx.setFillColor(CGColor(red: 1, green: 0.98, blue: 0.92, alpha: 1))
ctx.fillEllipse(in: CGRect(x: 492, y: 492, width: 40, height: 40))

// Save PNG into Asset Catalog
let fm = FileManager.default
let dir = "Resources/Assets.xcassets/AppIcon.appiconset"
try fm.createDirectory(atPath: dir, withIntermediateDirectories: true)

let outURL = URL(fileURLWithPath: "\(dir)/AppIcon.png")
let dest = CGImageDestinationCreateWithURL(outURL as CFURL, UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(dest, ctx.makeImage()!, nil)
CGImageDestinationFinalize(dest)

let contentsJSON = """
{
  "images" : [
    { "filename" : "AppIcon.png", "idiom" : "universal", "platform" : "ios", "size" : "1024x1024" }
  ],
  "info" : { "author" : "xcode", "version" : 1 }
}
"""
try contentsJSON.write(toFile: "\(dir)/Contents.json", atomically: true, encoding: .utf8)
try "{\"info\":{\"author\":\"xcode\",\"version\":1}}".write(toFile: "Resources/Assets.xcassets/Contents.json", atomically: true, encoding: .utf8)
print("Luxury 1024x1024 AppIcon generated!")
