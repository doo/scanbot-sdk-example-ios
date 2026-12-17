//
//  AccessibilityAnnouncerSwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
// @Tag("Accessibility Announcer Example")
import ScanbotSDK

struct AccessibilityAnnouncerSwiftUIView: View {

    // Use a separate announcer for each scanner or other independent stream of status messages.
    // Create it and use it on the main thread.
    @State private var announcer = SBSDKAccessibilityAnnouncer()

    var body: some View {
        Text("Accessibility Announcer")
            .task {
                // Announce a localized status message to VoiceOver, independent of the current VoiceOver focus.
                // The message is spoken once it has stayed unchanged for 100 ms.
                // A newer message replaces a pending one, and repeating the last spoken message is skipped.
                announcer.announce(NSLocalizedString("Document detected", comment: ""),
                                   expirationInterval: 2) { result in
                    // Check how the announcement ended, e.g. `.completed`, `.superseded` or `.unavailable`.
                    print("Announcement result: \(result)")
                }

                // Interrupt other speech for an important message.
                // On iOS versions before 17, the message is queued instead.
                // Note: called right after the message above, this replaces it before it is spoken,
                // so the first completion reports `.superseded`. In an app, announce each status when its event happens.
                announcer.announce(NSLocalizedString("Hold the device steady", comment: ""),
                                   priority: .high)
            }
            .onDisappear {
                // Cancel the outstanding announcements.
                announcer.cancel()
            }
    }
}
// @EndTag("Accessibility Announcer Example")

#Preview {
    AccessibilityAnnouncerSwiftUIView()
}
