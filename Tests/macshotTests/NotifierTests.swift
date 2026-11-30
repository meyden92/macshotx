import Foundation
import Testing
@testable import MacshotCore

/// A notification click opens only real web links; anything else falls back
/// to revealing the file.
@Test
func notificationClickOpensOnlyWebLinks() {
    #expect(Notifier.webURL("https://example.com/i/abc.png")?.host == "example.com")
    #expect(Notifier.webURL("HTTP://example.com/x") != nil)
    #expect(Notifier.webURL(nil) == nil)
    #expect(Notifier.webURL("$json:data.link$") == nil)
    #expect(Notifier.webURL("file:///etc/passwd") == nil)
    #expect(Notifier.webURL("https://") == nil)
}
