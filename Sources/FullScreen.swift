import AppKit

/// Whether an app covers a screen, so the edge markers stay off it (#25). Leaving out .fullScreenAuxiliary is not enough:
/// on macOS 27 windows that join all Spaces show on full-screen Spaces too, so CablePeek checks the window list itself.
enum FullScreen {
    /// The front app fills the screen, at most a menu bar or notch below the top, and either covers the top strip as well
    /// (games, some video players) or sits on a Space without a desktop (native full screen: green button or ⌃⌘F).
    /// A filled window on a normal desktop with the Dock hidden has the same size but does not count.
    static func covered(_ screen: NSScreen) -> Bool {
        guard let id = (screen.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? NSNumber)?.uint32Value,
              let list = CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID) as? [[String: Any]] else { return false }
        let s = CGDisplayBounds(id), me = ProcessInfo.processInfo.processIdentifier
        func bounds(_ w: [String: Any]) -> CGRect { (w[kCGWindowBounds as String] as? NSDictionary).flatMap { CGRect(dictionaryRepresentation: $0) } ?? .null }
        func level(_ w: [String: Any]) -> Int { w[kCGWindowLayer as String] as? Int ?? 0 }
        func pid(_ w: [String: Any]) -> Int32 { w[kCGWindowOwnerPID as String] as? Int32 ?? 0 }
        // The list runs front to back: the first normal window on this screen belongs to the front app. Use all of its
        // windows together: Chrome in full screen is a stack of strips (tabs, toolbar, page), none of them full size.
        guard let front = list.first(where: { level($0) == 0 && pid($0) != me && bounds($0).intersects(s) }).map(pid) else { return false }
        let rects = list.filter { level($0) == 0 && pid($0) == front }.map(bounds)
        // Every point of a 24 × 24 grid over the area lies in one of the windows.
        func covers(_ a: CGRect) -> Bool {
            (0..<24).allSatisfy { i in (0..<24).allSatisfy { j in
                let p = CGPoint(x: a.minX + (CGFloat(i) + 0.5) * a.width / 24, y: a.minY + (CGFloat(j) + 0.5) * a.height / 24)
                return rects.contains { $0.contains(p) }
            } }
        }
        guard covers(CGRect(x: s.minX, y: s.minY + 44, width: s.width, height: s.height - 44)) else { return false }
        if covers(s) { return true }
        // Normal Spaces keep the desktop (wallpaper, Finder's icons) behind the windows; full-screen Spaces have none.
        let icons = CGWindowLevelForKey(.desktopIconWindow)
        return !list.contains { level($0) <= Int(icons) && bounds($0).contains(s)
            && ["Wallpaper", "Dock", "Finder"].contains($0[kCGWindowOwnerName as String] as? String ?? "") }
    }
}
