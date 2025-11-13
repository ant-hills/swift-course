# Capstone Project: Your First Mac App

⏱️ **Time Estimate**: 17 hours
🎯 **Objectives**: Build a complete macOS application using SwiftUI

## Project Overview

You'll build **QuickNote** - a simple note-taking Mac app where users can:
- Create and edit notes
- Save notes locally
- View a list of all notes
- Delete notes

This project consolidates everything you learned in the beginner section!

## Prerequisites

- Completed lessons 01-06
- Xcode 15+ installed
- Basic understanding of Swift fundamentals

## What You'll Build

![QuickNote App Concept]

**Features**:
1. Main window with sidebar showing note list
2. Editor area for writing notes
3. Add/delete note buttons
4. Auto-save functionality
5. Simple macOS-style interface

## Skills You'll Practice

- ✅ SwiftUI views and layouts
- ✅ State management with @State and @Binding
- ✅ Lists and navigation
- ✅ User input handling
- ✅ Data persistence (JSON)
- ✅ File I/O operations
- ✅ macOS app structure

## Project Structure

```
QuickNote/
├── QuickNoteApp.swift       # App entry point
├── Models/
│   └── Note.swift           # Note data model
├── Views/
│   ├── ContentView.swift    # Main app view
│   ├── NoteListView.swift   # Sidebar with notes
│   └── NoteEditorView.swift # Editor area
└── Services/
    └── NoteStore.swift      # Save/load notes
```

## Getting Started

### Step 1: Create New Project

1. Open Xcode
2. File → New → Project
3. Select "macOS" → "App"
4. Product Name: "QuickNote"
5. Interface: SwiftUI
6. Language: Swift
7. Click "Create"

### Step 2: Choose Your Path

**Option A: Build from scratch** (Recommended)
- Follow the detailed walkthrough in `lesson.md`
- Type all code yourself for maximum learning

**Option B: Use starter template**
- Open `project-starter/` in Xcode
- Fill in the TODOs marked in comments
- Good for guided practice

**Option C: Study the solution**
- Open `project-solution/` to see complete code
- Only after attempting yourself!

## Learning Approach

1. **Read** `lesson.md` for step-by-step instructions
2. **Build** the project feature by feature
3. **Test** each feature as you add it
4. **Debug** any errors you encounter
5. **Experiment** with enhancements

## Bonus Challenges

After completing the basic app, try:
- 🎨 Add custom colors and styling
- 🔍 Implement note search
- 📁 Organize notes into categories
- ⌨️ Add keyboard shortcuts
- 🌙 Support dark mode
- ☁️ Sync notes with iCloud

## Success Criteria

Your app should:
- ✅ Launch without errors
- ✅ Create new notes
- ✅ Display list of notes
- ✅ Edit and save notes
- ✅ Delete notes
- ✅ Persist data across app restarts

## Getting Help

If you're stuck:
1. Re-read the relevant lesson (01-06)
2. Check the error message carefully
3. Compare your code with `project-solution/`
4. Experiment with small changes
5. Take a break and return fresh

## Next Steps

After completing this project:
1. Move to `02_intermediate/` for advanced Swift
2. Continue to `03_mac-apps/` for deeper macOS development
3. Share your app and get feedback!

**Ready to build your first Mac app? Let's go! 🚀**
