import AppKit
import PDFKit

// From the repository root: swift scripts/generate-biography-covers.swift
let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let input = root.appendingPathComponent("pdfs")
let output = root.appendingPathComponent("assets/biography-covers")
let fileManager = FileManager.default
let pdfs = try fileManager.contentsOfDirectory(at: input, includingPropertiesForKeys: nil)
    .filter { $0.pathExtension.lowercased() == "pdf" }
try fileManager.createDirectory(at: output, withIntermediateDirectories: true)

for pdf in pdfs {
    guard let document = PDFDocument(url: pdf), let page = document.page(at: 0) else {
        throw CocoaError(.fileReadCorruptFile, userInfo: [NSURLErrorKey: pdf])
    }

    let bounds = page.bounds(for: .cropBox)
    let width: CGFloat = 540
    let height = (width * bounds.height / bounds.width).rounded()
    let cover = page.thumbnail(of: CGSize(width: width, height: height), for: .cropBox)
    guard let tiff = cover.tiffRepresentation,
          let bitmap = NSBitmapImageRep(data: tiff),
          let jpeg = bitmap.representation(using: .jpeg, properties: [.compressionFactor: 0.9]) else {
        throw CocoaError(.fileWriteUnknown, userInfo: [NSURLErrorKey: pdf])
    }

    let filename = pdf.deletingPathExtension().lastPathComponent + ".jpg"
    try jpeg.write(to: output.appendingPathComponent(filename), options: .atomic)
}
