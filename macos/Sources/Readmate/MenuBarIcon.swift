import AppKit

/// 顶部菜单栏图标：正面线性矢量鹦鹉模板图（18×18pt，isTemplate = true）。
/// 呼应应用图标与划词图标的圆润鹦鹉主题，按 macOS 菜单栏视觉规范独立绘制，
/// 由系统自动适配浅色/深色菜单栏、副屏变暗及选中高亮。
enum MenuBarIcon {
    static let image: NSImage = render()

    private static func render() -> NSImage {
        let image = NSImage(size: NSSize(width: 18, height: 18), flipped: true) { _ in
            NSColor.black.setStroke()
            NSColor.black.setFill()

            // 圆润饱满的身体轮廓（线宽 1.5pt，与系统 SF Symbols 视觉重量一致）
            let body = NSBezierPath()
            body.lineWidth = 1.5
            body.lineCapStyle = .round
            body.lineJoinStyle = .round
            body.move(to: NSPoint(x: 7.0, y: 4.5))
            body.curve(
                to: NSPoint(x: 2.4, y: 10.2),
                controlPoint1: NSPoint(x: 3.8, y: 4.9),
                controlPoint2: NSPoint(x: 2.4, y: 7.2)
            )
            body.curve(
                to: NSPoint(x: 9.0, y: 16.0),
                controlPoint1: NSPoint(x: 2.4, y: 13.8),
                controlPoint2: NSPoint(x: 5.1, y: 16.0)
            )
            body.curve(
                to: NSPoint(x: 15.6, y: 10.2),
                controlPoint1: NSPoint(x: 12.9, y: 16.0),
                controlPoint2: NSPoint(x: 15.6, y: 13.8)
            )
            body.curve(
                to: NSPoint(x: 11.0, y: 4.5),
                controlPoint1: NSPoint(x: 15.6, y: 7.2),
                controlPoint2: NSPoint(x: 14.2, y: 4.9)
            )
            body.stroke()

            // 头顶双羽呆毛
            let crest = NSBezierPath()
            crest.lineWidth = 1.45
            crest.lineCapStyle = .round
            crest.lineJoinStyle = .round
            crest.move(to: NSPoint(x: 7.0, y: 4.5))
            crest.curve(
                to: NSPoint(x: 6.4, y: 2.3),
                controlPoint1: NSPoint(x: 6.8, y: 3.6),
                controlPoint2: NSPoint(x: 6.6, y: 2.9)
            )
            crest.curve(
                to: NSPoint(x: 8.6, y: 3.6),
                controlPoint1: NSPoint(x: 7.4, y: 2.3),
                controlPoint2: NSPoint(x: 8.2, y: 2.9)
            )
            crest.curve(
                to: NSPoint(x: 10.3, y: 1.8),
                controlPoint1: NSPoint(x: 8.9, y: 2.5),
                controlPoint2: NSPoint(x: 9.6, y: 1.9)
            )
            crest.curve(
                to: NSPoint(x: 11.0, y: 4.5),
                controlPoint1: NSPoint(x: 10.9, y: 2.6),
                controlPoint2: NSPoint(x: 11.0, y: 3.6)
            )
            crest.stroke()

            // 双眼
            NSBezierPath(ovalIn: NSRect(x: 5.1, y: 7.6, width: 2.0, height: 2.2)).fill()
            NSBezierPath(ovalIn: NSRect(x: 10.9, y: 7.6, width: 2.0, height: 2.2)).fill()

            // 鹦鹉小喙
            let beak = NSBezierPath()
            beak.move(to: NSPoint(x: 9.0, y: 9.6))
            beak.curve(
                to: NSPoint(x: 10.7, y: 10.9),
                controlPoint1: NSPoint(x: 10.0, y: 9.6),
                controlPoint2: NSPoint(x: 10.7, y: 10.2)
            )
            beak.curve(
                to: NSPoint(x: 9.0, y: 13.4),
                controlPoint1: NSPoint(x: 10.6, y: 12.1),
                controlPoint2: NSPoint(x: 9.6, y: 13.0)
            )
            beak.curve(
                to: NSPoint(x: 7.3, y: 10.9),
                controlPoint1: NSPoint(x: 8.4, y: 13.0),
                controlPoint2: NSPoint(x: 7.4, y: 12.1)
            )
            beak.curve(
                to: NSPoint(x: 9.0, y: 9.6),
                controlPoint1: NSPoint(x: 7.3, y: 10.2),
                controlPoint2: NSPoint(x: 8.0, y: 9.6)
            )
            beak.close()
            beak.fill()

            return true
        }
        image.isTemplate = true
        image.accessibilityDescription = "Readmate"
        return image
    }
}
