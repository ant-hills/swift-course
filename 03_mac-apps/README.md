# 03_mac-apps - macOS Application Development Mastery

⏱️ **Total Time**: ~80 hours

## Overview

This is the heart of the course! Deep dive into macOS app development with SwiftUI and AppKit. You'll learn everything needed to build professional Mac applications ready for the App Store.

## Section Structure

### Core Lessons (10 lessons, ~50 hours)

**01_swiftui-vs-appkit** (4 hours)
- When to use SwiftUI vs AppKit
- Interoperability between frameworks
- Migration strategies
- Strengths and limitations

**02_app-lifecycle-and-architecture** (5 hours)
- macOS app lifecycle
- App delegate and scene delegate
- MVVM and other architectural patterns
- State management strategies

**03_windows-and-views** (5 hours)
- Creating and managing windows
- Window controllers
- View hierarchies
- Window positioning and sizing

**04_menus-toolbar-shortcuts** (5 hours)
- Menu bar structure
- Custom menus and menu items
- Toolbars and toolbar items
- Keyboard shortcuts
- Context menus

**05_data-persistence** (5 hours)
- UserDefaults for settings
- File system access
- JSON persistence
- Property list files
- Security scoped bookmarks

**06_coredata-and-cloudkit** (6 hours)
- Core Data fundamentals
- Managed object context
- CloudKit integration
- Syncing across devices
- Conflict resolution

**07_entitlements-sandboxing** (5 hours)
- App sandboxing requirements
- Entitlements explained
- File access permissions
- Network entitlements
- Security best practices

**08_notarization-and-distribution** (5 hours)
- Code signing
- Notarization process
- App Store submission
- Distribution outside App Store
- TestFlight for Mac

**09_performance-and-instruments** (5 hours)
- Profiling with Instruments
- Memory management
- CPU optimization
- Reducing app launch time
- Battery efficiency

**10_accessibility-and-localization** (5 hours)
- VoiceOver support
- Keyboard navigation
- Localizing strings
- Supporting multiple languages
- Right-to-left languages

### Practice Projects (3 projects, ~30 hours)

**01_simple-note-app** (10 hours)
Build a document-based note app with:
- Multiple windows
- JSON-based storage
- Rich text editing
- Search functionality
- iCloud sync

**02_productivity-timer** (10 hours)
Create a Pomodoro timer with:
- Menu bar integration
- Notifications
- Preferences window
- Statistics tracking
- Custom sounds

**03_status-bar-utility** (10 hours)
Develop a menu bar app with:
- Status bar icon
- Dropdown menu
- Global hotkeys
- System integration
- Background operation

## Prerequisites

- Completed `01_beginner/` and `02_intermediate/`
- Xcode 15+
- Apple Developer account (free tier sufficient)
- macOS 13.0 (Ventura) or later

## Learning Objectives

By completing this section, you will:
- ✅ Build complete macOS applications from scratch
- ✅ Master both SwiftUI and AppKit frameworks
- ✅ Implement data persistence and sync
- ✅ Understand macOS security model
- ✅ Publish apps to the Mac App Store
- ✅ Optimize app performance
- ✅ Make apps accessible to all users
- ✅ Support multiple languages

## Recommended Learning Path

### Weeks 1-2: Foundations
- Complete lessons 01-03
- Understand macOS app structure
- Practice with windows and views

### Weeks 3-4: Functionality
- Complete lessons 04-05
- Add menus and shortcuts
- Implement data persistence

### Weeks 5-6: Advanced Features
- Complete lessons 06-07
- CoreData and CloudKit
- Security and sandboxing

### Weeks 7-8: Distribution
- Complete lessons 08-10
- Performance optimization
- Accessibility and localization

### Weeks 9-12: Projects
- Build all three practice projects
- Experiment with your own ideas
- Publish to App Store (optional)

## What Makes macOS Special

Unlike iOS, macOS apps have unique considerations:
- **Multiple windows**: Users expect to open many windows
- **Menu bar**: Rich menu system with many options
- **Keyboard-first**: Power users rely on shortcuts
- **File system**: Direct file access expected
- **Mouse/trackpad**: Hover states, right-click menus
- **Larger screens**: More information density
- **Longer sessions**: Apps run for days/weeks
- **Power features**: Users expect pro functionality

## Real-World Examples

Throughout this section, you'll study real patterns from popular Mac apps:
- 📝 Notes-style document apps
- ⏱️ Menu bar utilities
- 🎨 Creative tools
- 📊 Productivity apps
- 🔧 Developer tools

## Tips for Success

1. **Use a real Mac** - Simulators can't replicate everything
2. **Study Apple's HIG** - Human Interface Guidelines are essential
3. **Use Apple apps** - Study Notes, Calendar, Reminders
4. **Iterate frequently** - Build, test, refine
5. **Think like a user** - What would make YOUR workflow better?
6. **Start simple** - Add complexity gradually
7. **Test on older hardware** - Performance matters

## Required Developer Tools

- Xcode 15+ (free from Mac App Store)
- SF Symbols app (free from Apple)
- Accessibility Inspector (included with Xcode)
- Instruments (included with Xcode)
- Optional: Sketch/Figma for mockups

## Common Pitfalls to Avoid

- ❌ Ignoring sandboxing until the end
- ❌ Not testing with different window sizes
- ❌ Forgetting keyboard shortcuts
- ❌ Poor menu organization
- ❌ Neglecting accessibility
- ❌ Hardcoding strings (breaks localization)
- ❌ Over-complicating architecture early

## Success Criteria

After this section, you should be able to:
- ✅ Create a new Mac app from scratch
- ✅ Implement proper app architecture
- ✅ Handle multiple windows effectively
- ✅ Persist and sync data
- ✅ Submit an app to the Mac App Store
- ✅ Debug performance issues
- ✅ Support accessibility features
- ✅ Localize for multiple languages

## Next Steps

After mastering Mac apps, proceed to `04_advanced/` for expert-level topics like design patterns, compiler optimization, and building Swift packages.

**Ready to become a Mac developer? Let's build amazing apps! 🚀**
