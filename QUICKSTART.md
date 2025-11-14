# 🚀 Quick Start Guide

Get your iOS LibraryShowcase app running in 5 minutes!

---

## ⚡ Fast Setup

### 1. Create Xcode Project

```bash
# Open Xcode
# File → New → Project
# Select: iOS → App
# Product Name: LibraryShowcase
# Interface: SwiftUI
# Language: Swift
```

### 2. Copy Source Files

```bash
# Clone this repo
git clone https://github.com/xvictorxdart/claudeTest.git
cd claudeTest

# Copy to your Xcode project (replace /path/to/your/LibraryShowcase)
cp -R LibraryShowcase/* /path/to/your/LibraryShowcase/LibraryShowcase/

# Remove default files from Xcode project
rm /path/to/your/LibraryShowcase/LibraryShowcase/ContentView.swift
```

### 3. Add Files to Xcode

1. In Xcode Project Navigator, right-click on `LibraryShowcase` folder
2. Select **"Add Files to LibraryShowcase..."**
3. Select these folders:
   - App
   - Core
   - Models
   - ViewModels
   - Views
   - Config
   - Resources
4. Uncheck "Copy items if needed"
5. Select "Create groups"
6. Click **Add**

### 4. Run!

Press **⌘R** or click ▶️

---

## 🎯 What You'll See

1. **Splash Screen** - Animated loading screen (2 seconds)
2. **Home Screen** - List of 3 sample libraries
3. **Tap a library** - See detailed information and demo code

---

## 🔧 Customize Your App

### Change App Name

`Xcode → Select Project → General → Display Name`

### Add Your Libraries

Edit: `LibraryShowcase/Models/Library.swift`

```swift
static let samples: [Library] = [
    Library(
        id: "your-id",
        name: "Your Library",
        description: "Your description",
        icon: "🚀",
        // ... more fields
    )
]
```

### Connect to Backend

Edit: `LibraryShowcase/Config/AppConfiguration.swift`

```swift
static let apiBaseURL = "https://your-api.com"
static let useMockData = false // Use real backend
```

---

## 📱 Project Features

- ✅ Splash screen with backend loading
- ✅ Library list with search
- ✅ Detail view with demos
- ✅ Pull to refresh
- ✅ Error handling
- ✅ Mock data for testing
- ✅ MVVM architecture
- ✅ iOS 16+ SwiftUI

---

## 🆘 Common Issues

**Build Error: "Cannot find type 'Library'"**
- Make sure you added all folders to Xcode (Step 3)

**App crashes on launch**
- Verify `LibraryShowcaseApp.swift` has `@main` attribute
- Check all files are in the target

**No data showing**
- Mock data is enabled by default
- Check `AppConfiguration.useMockData = true`

---

## 📚 Next Steps

1. ✅ Run the app
2. 📖 Read full [README.md](README.md) for detailed docs
3. 🎨 Customize colors in `Color+Extensions.swift`
4. 📱 Add your own libraries to `Library.swift`
5. 🌐 Build your backend API (optional)

---

## 💡 Pro Tips

- Use **⌘ + Shift + K** to clean build folder
- Use **⌘ + B** to build without running
- Use **⌘ + R** to build and run
- Preview views with `#Preview` in Xcode canvas

---

**Need help?** Check the full [README.md](README.md) or open an issue!

Happy coding! 🎉
