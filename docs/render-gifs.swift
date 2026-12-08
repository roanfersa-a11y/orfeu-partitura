import AppKit
import Foundation

let width = 960
let height = 540
let paper = color(0x101010)
let panel = color(0x181818)
let surface = color(0x232323)
let ink = color(0xF5F4F2)
let muted = color(0xA4A39F)
let line = color(0x333331)
let accent = color(0xFB5729)

let titleFont = NSFont.systemFont(ofSize: 26, weight: .semibold)
let bodyFont = NSFont.systemFont(ofSize: 15, weight: .regular)
let smallFont = NSFont.systemFont(ofSize: 13, weight: .medium)
let monoFont = NSFont.monospacedSystemFont(ofSize: 14, weight: .regular)

func color(_ hex: UInt32, _ alpha: CGFloat = 1) -> NSColor {
  NSColor(srgbRed: CGFloat((hex >> 16) & 0xff) / 255, green: CGFloat((hex >> 8) & 0xff) / 255, blue: CGFloat(hex & 0xff) / 255, alpha: alpha)
}
func clamp(_ value: CGFloat) -> CGFloat { min(1, max(0, value)) }
func rect(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat) -> NSRect {
  NSRect(x: x, y: CGFloat(height) - y - h, width: w, height: h)
}
func roundRect(_ r: NSRect, _ radius: CGFloat, _ fill: NSColor, _ stroke: NSColor? = nil) {
  let path = NSBezierPath(roundedRect: r, xRadius: radius, yRadius: radius)
  fill.setFill()
  path.fill()
  if let stroke { stroke.setStroke(); path.lineWidth = 1; path.stroke() }
}
func text(_ value: String, _ r: NSRect, _ font: NSFont, _ fill: NSColor, _ align: NSTextAlignment = .left) {
  let style = NSMutableParagraphStyle()
  style.alignment = align
  style.lineBreakMode = .byTruncatingTail
  value.draw(in: r, withAttributes: [.font: font, .foregroundColor: fill, .paragraphStyle: style])
}

func frameImage(_ draw: () -> Void) -> NSBitmapImageRep {
  let space = CGColorSpaceCreateDeviceRGB()
  guard let ctx = CGContext(data: nil, width: width, height: height, bitsPerComponent: 8, bytesPerRow: 0, space: space, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue) else { exit(1) }
  NSGraphicsContext.saveGraphicsState()
  NSGraphicsContext.current = NSGraphicsContext(cgContext: ctx, flipped: false)
  paper.setFill()
  NSRect(x: 0, y: 0, width: width, height: height).fill()
  draw()
  NSGraphicsContext.restoreGraphicsState()
  guard let image = ctx.makeImage() else { exit(1) }
  return NSBitmapImageRep(cgImage: image)
}

func savePNG(_ rep: NSBitmapImageRep, _ path: String) {
  guard let png = rep.representation(using: .png, properties: [:]) else { exit(1) }
  try! png.write(to: URL(fileURLWithPath: path))
}
func shell(_ arguments: [String]) {
  let task = Process()
  task.executableURL = URL(fileURLWithPath: "/usr/bin/env")
  task.arguments = arguments
  try! task.run()
  task.waitUntilExit()
  if task.terminationStatus != 0 { exit(task.terminationStatus) }
}

func clock(_ seconds: Int) -> String {
  String(format: "%d:%02d", seconds / 60, seconds % 60)
}

func trecho(frame: Int) -> NSBitmapImageRep {
  let start = 18
  let end = min(102, 28 + frame * 2)
  let recording = frame >= 48
  return frameImage {
    text("Orfeu Partitura", rect(36, 28, 300, 22), smallFont, muted)
    text(recording ? "Gravando o trecho" : "Escolha o trecho", rect(36, 54, 600, 36), titleFont, ink)
    text(recording ? clock(min(44, (frame - 48) * 2)) : "Vídeo com som", rect(700, 64, 220, 22), bodyFont, muted, .right)

    let bar = rect(36, 140, 888, 18)
    roundRect(bar, 9, surface)
    let spanX = 36 + 888 * CGFloat(start) / 180
    let spanW = max(24, 888 * CGFloat(end - start) / 180)
    roundRect(rect(spanX, 140, spanW, 18), 9, accent)
    roundRect(rect(spanX - 7, 132, 14, 34), 7, ink)
    roundRect(rect(spanX + spanW - 7, 132, 14, 34), 7, ink)

    text("Início", rect(36, 190, 80, 18), smallFont, muted)
    text("Fim", rect(280, 190, 80, 18), smallFont, muted)
    roundRect(rect(36, 214, 120, 44), 12, surface, line)
    roundRect(rect(280, 214, 120, 44), 12, surface, line)
    text(clock(start), rect(36, 224, 120, 24), monoFont, ink, .center)
    text(clock(end), rect(280, 224, 120, 24), monoFont, ink, .center)
    text("Duração \(clock(max(0, end - start)))", rect(430, 226, 220, 22), bodyFont, muted)

    let button = rect(36, 300, 888, 56)
    roundRect(button, 28, recording ? color(0x2A1814) : accent, recording ? accent : nil)
    text(recording ? "Gravando…" : "Gravar", rect(36, 316, 888, 26), titleFont, .white, .center)
    text(recording
      ? "O vídeo segue tocando. Anúncios e pausas ficam de fora."
      : "O trecho leva o tempo que dura. A partitura abre quando termina.",
      rect(36, 376, 888, 24), bodyFont, muted, .center)
  }
}

let notes = ["C4  E4  G4", "A4  G4  E4", "F4  G4  A4", "B4  G4  C5"]
let chords = ["C", "Am", "F", "G"]

func partitura(frame: Int) -> NSBitmapImageRep {
  let lit = min(3, frame / 10)
  let opening = frame >= 44
  return frameImage {
    text("Partitura", rect(36, 24, 200, 18), smallFont, muted)
    text("Com o vídeo", rect(760, 22, 164, 22), smallFont, opening ? accent : muted, .right)
    for index in 0..<4 {
      let y = 64 + CGFloat(index) * 78
      let on = index <= lit
      roundRect(rect(36, y, 888, 68), 12, on && index == lit ? color(0x2A1814) : panel, index == lit ? accent : line)
      text("Compasso \(index + 1)", rect(54, y + 12, 180, 20), smallFont, ink)
      text(chords[index], rect(780, y + 12, 120, 20), smallFont, muted, .right)
      text(notes[index], rect(54, y + 36, 700, 22), monoFont, on ? ink : muted)
    }
    if opening {
      roundRect(rect(36, 392, 888, 108), 14, panel, accent)
      text("A extensão grava a peça e abre o Orfeu", rect(54, 410, 700, 24), bodyFont, ink)
      text("/peca/…   ·   partitura, tomada do trecho e mixagem", rect(54, 442, 780, 22), smallFont, muted)
    } else {
      text("As notas que estão soando acendem. Dá para ouvir o piano, a música, ou os dois.", rect(36, 400, 888, 24), bodyFont, muted)
    }
  }
}

let root = URL(fileURLWithPath: CommandLine.arguments[1])
let frames = root.appendingPathComponent("frames")
try? FileManager.default.removeItem(at: frames)
try! FileManager.default.createDirectory(at: frames, withIntermediateDirectories: true)

func render(_ name: String, _ count: Int, _ draw: (Int) -> NSBitmapImageRep) {
  let dir = frames.appendingPathComponent(name)
  try! FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
  for index in 0..<count {
    savePNG(draw(index), dir.appendingPathComponent(String(format: "%03d.png", index)).path)
  }
  let pattern = dir.appendingPathComponent("%03d.png").path
  let palette = dir.appendingPathComponent("palette.png")
  shell(["ffmpeg", "-y", "-framerate", "12", "-i", pattern, "-vf", "palettegen=max_colors=48:stats_mode=diff", "-update", "1", palette.path])
  shell(["ffmpeg", "-y", "-framerate", "12", "-i", pattern, "-i", palette.path, "-lavfi", "paletteuse=dither=bayer:bayer_scale=2", root.appendingPathComponent("\(name).gif").path])
}

render("trecho", 72, trecho)
render("partitura", 64, partitura)
try? FileManager.default.removeItem(at: frames)
print("pronto")
