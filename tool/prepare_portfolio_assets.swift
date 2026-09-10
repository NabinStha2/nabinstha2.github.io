// macOS asset preparation using the existing NS branding and supplied PDF.
// Run from the repository root: swift tool/prepare_portfolio_assets.swift
import AppKit
import Foundation
import PDFKit

enum PreparationError: Error {
    case invalidResume, unexpectedEmailLinks, cannotWrite(String)
}

let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let original = root.appendingPathComponent("pdf/Resume.pdf")
guard let resume = PDFDocument(url: original) else {
    throw PreparationError.invalidResume
}

if CommandLine.arguments.contains("--inspect-resume") {
    print(resume.string ?? "No extractable text")
    for index in 0..<resume.pageCount {
        for annotation in resume.page(at: index)?.annotations ?? [] {
            if let url = annotation.url { print("Page \(index + 1) link: \(url)") }
        }
    }
} else {
    let correctEmail = URL(string: "mailto:nabinstha246@gmail.com")!
    var matchedEmail = false
    for index in 0..<resume.pageCount {
        for annotation in resume.page(at: index)?.annotations ?? [] {
            if annotation.url?.absoluteString == "mailto:sidstha58@gmail.com" {
                annotation.url = correctEmail
                matchedEmail = true
            } else if annotation.url == correctEmail {
                matchedEmail = true
            }
        }
    }
    guard matchedEmail else { throw PreparationError.unexpectedEmailLinks }
    let corrected = root.appendingPathComponent("pdf/Nabin_Shrestha_Resume.pdf")
    guard resume.write(to: corrected) else {
        throw PreparationError.cannotWrite(corrected.path)
    }
    print("Prepared corrected resume copy; original PDF preserved.")

    for size in [180, 192, 512] {
        let side = CGFloat(size)
        let bitmap = NSBitmapImageRep(bitmapDataPlanes: nil,
            pixelsWide: size, pixelsHigh: size, bitsPerSample: 8,
            samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
            colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
        NSGraphicsContext.saveGraphicsState()
        NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: bitmap)
        NSColor(srgbRed: 244/255, green: 244/255, blue: 239/255, alpha: 1).setFill()
        NSBezierPath(rect: NSRect(x: 0, y: 0, width: side, height: side)).fill()
        // Keep the mark inside the central maskable safe area.
        let font = NSFont(name: "Georgia", size: side * 0.38)
            ?? NSFont.systemFont(ofSize: side * 0.38)
        let attributes: [NSAttributedString.Key: Any] = [
            .font: font,
            .foregroundColor: NSColor(srgbRed: 23/255, green: 23/255, blue: 23/255, alpha: 1)
        ]
        let mark = "NS" as NSString
        let textSize = mark.size(withAttributes: attributes)
        mark.draw(at: NSPoint(x: (side - textSize.width) / 2,
                             y: (side - textSize.height) / 2),
                  withAttributes: attributes)
        NSGraphicsContext.restoreGraphicsState()
        let output = root.appendingPathComponent("web/icons/ns-\(size).png")
        guard let png = bitmap.representation(using: .png, properties: [:]) else {
            throw PreparationError.cannotWrite(output.path)
        }
        try png.write(to: output, options: .atomic)
        print("Prepared \(output.lastPathComponent)")
    }
}
