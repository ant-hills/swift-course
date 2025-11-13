# Lesson: SwiftUI vs AppKit

⏱️ **Time Estimate**: 4 hours
🎯 **Objectives**: Understand when to use SwiftUI, AppKit, or both

## SwiftUI Overview

SwiftUI is Apple's modern declarative UI framework introduced in 2019.

### Advantages

✅ **Declarative syntax** - Describe what, not how
✅ **Live previews** - See changes instantly
✅ **Cross-platform** - Share code with iOS/iPadOS
✅ **Built-in animations** - Smooth transitions by default
✅ **Reactive** - UI updates automatically with state changes
✅ **Less code** - Concise and readable
✅ **Modern patterns** - Built for Combine and async/await

### Limitations

❌ **macOS-specific features** - Some AppKit features missing
❌ **Customization limits** - Less control over details
❌ **Debugging** - Harder to trace view hierarchy
❌ **Legacy support** - Requires macOS 10.15+
❌ **Documentation** - Newer, less Stack Overflow answers
❌ **Performance** - Can be slower for complex UIs

### SwiftUI Example

```swift
import SwiftUI

struct ContentView: View {
    @State private var name = ""

    var body: some View {
        VStack {
            Text("Hello, \(name.isEmpty ? "World" : name)!")
                .font(.largeTitle)

            TextField("Enter your name", text: $name)
                .textFieldStyle(.roundedBorder)
                .padding()

            Button("Reset") {
                name = ""
            }
        }
        .frame(width: 400, height: 300)
        .padding()
    }
}
```

## AppKit Overview

AppKit is Apple's mature UI framework, used since the first Mac OS X.

### Advantages

✅ **Mature and stable** - 20+ years of development
✅ **Complete features** - Every macOS UI element available
✅ **Performance** - Highly optimized
✅ **Customization** - Full control over every pixel
✅ **Documentation** - Extensive guides and examples
✅ **Backwards compatible** - Supports older macOS versions
✅ **Debugging** - Familiar tools and techniques

### Limitations

❌ **Imperative** - More verbose code
❌ **Manual updates** - Must update UI explicitly
❌ **Storyboards** - Interface Builder can be unwieldy
❌ **Learning curve** - More concepts to master
❌ **macOS only** - No code sharing with iOS

### AppKit Example

```swift
import AppKit

class ViewController: NSViewController {
    private let nameField = NSTextField()
    private let label = NSTextField()
    private let button = NSButton()

    override func loadView() {
        view = NSView()
        view.frame = NSRect(x: 0, y: 0, width: 400, height: 300)

        setupUI()
        setupLayout()
    }

    private func setupUI() {
        label.stringValue = "Hello, World!"
        label.isEditable = false
        label.isBordered = false
        label.font = .systemFont(ofSize: 24)

        nameField.placeholderString = "Enter your name"

        button.title = "Reset"
        button.target = self
        button.action = #selector(resetTapped)

        view.addSubview(label)
        view.addSubview(nameField)
        view.addSubview(button)
    }

    private func setupLayout() {
        // Layout code...
    }

    @objc private func resetTapped() {
        nameField.stringValue = ""
        updateLabel()
    }

    private func updateLabel() {
        let name = nameField.stringValue
        label.stringValue = name.isEmpty ? "Hello, World!" : "Hello, \(name)!"
    }
}
```

## Decision Matrix

| Feature | Use SwiftUI | Use AppKit |
|---------|-------------|------------|
| New project | ✅ | Consider |
| Target macOS 10.15+ | ✅ | Either |
| Target macOS 10.14 or earlier | ❌ | ✅ |
| Simple CRUD app | ✅ | Overkill |
| Complex custom UI | Maybe | ✅ |
| Need specific control | Maybe | ✅ |
| Cross-platform code | ✅ | ❌ |
| Menu bar app | Either | ✅ Better |
| Document-based app | ✅ | ✅ |
| Learning project | ✅ | For depth |

## Interoperability

You can mix SwiftUI and AppKit in the same app!

### SwiftUI in AppKit (NSHostingView)

```swift
import SwiftUI
import AppKit

class AppKitViewController: NSViewController {
    override func loadView() {
        // Wrap SwiftUI view in NSHostingView
        let swiftUIView = ContentView()
        let hostingView = NSHostingView(rootView: swiftUIView)

        self.view = hostingView
    }
}
```

### AppKit in SwiftUI (NSViewRepresentable)

```swift
import SwiftUI
import AppKit

struct ColorWell: NSViewRepresentable {
    @Binding var color: NSColor

    func makeNSView(context: Context) -> NSColorWell {
        let colorWell = NSColorWell()
        colorWell.color = color
        colorWell.target = context.coordinator
        colorWell.action = #selector(Coordinator.colorChanged(_:))
        return colorWell
    }

    func updateNSView(_ nsView: NSColorWell, context: Context) {
        nsView.color = color
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject {
        var parent: ColorWell

        init(_ parent: ColorWell) {
            self.parent = parent
        }

        @objc func colorChanged(_ sender: NSColorWell) {
            parent.color = sender.color
        }
    }
}

// Usage in SwiftUI
struct ContentView: View {
    @State private var selectedColor = NSColor.blue

    var body: some View {
        VStack {
            ColorWell(color: $selectedColor)
            Text("Selected color")
                .foregroundColor(Color(selectedColor))
        }
    }
}
```

## Real-World Strategy

### Start with SwiftUI

For new apps in 2024, start with SwiftUI:

```swift
@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .commands {
            // Add custom menu commands
        }
    }
}
```

### Add AppKit When Needed

When you hit SwiftUI limitations, add AppKit:

```swift
// Custom AppKit view for advanced features
struct AdvancedView: NSViewRepresentable {
    func makeNSView(context: Context) -> NSView {
        let customAppKitView = MyCustomAppKitView()
        return customAppKitView
    }

    func updateNSView(_ nsView: NSView, context: Context) {
        // Update when SwiftUI state changes
    }
}
```

## Migration Strategies

### Gradual Migration (AppKit → SwiftUI)

1. Keep existing AppKit code
2. Add new features in SwiftUI
3. Migrate views incrementally
4. Test thoroughly at each step

### Hybrid Approach

```swift
class MainWindowController: NSWindowController {
    override func windowDidLoad() {
        // Hybrid: AppKit window, SwiftUI content
        let swiftUIView = ContentView()
        let hostingView = NSHostingView(rootView: swiftUIView)

        window?.contentView = hostingView
    }
}
```

## Recommendations

### Choose SwiftUI if:
- Building new app
- Targeting macOS 13+
- Want rapid development
- Planning iOS version
- UI is standard patterns

### Choose AppKit if:
- Maintaining existing app
- Need advanced customization
- Targeting older macOS
- Performance is critical
- Using AppKit-only features

### Use Both if:
- 90% SwiftUI, 10% AppKit for special features
- Gradual migration
- Leveraging strengths of each

## Practice Exercises

1. **Build a simple calculator** - Try both SwiftUI and AppKit
2. **Compare code sizes** - Count lines, note differences
3. **Create a hybrid view** - Embed AppKit in SwiftUI
4. **Profile performance** - Use Instruments to compare
5. **Study Apple apps** - Which framework do they use?

## Summary

- ✅ SwiftUI is modern, declarative, and cross-platform
- ✅ AppKit is mature, powerful, and fully-featured
- ✅ Both can coexist in the same app
- ✅ Start with SwiftUI, add AppKit as needed
- ✅ Migration can be gradual

**Next**: Lesson 02 - App Lifecycle and Architecture!
