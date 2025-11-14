# 📱 LibraryShowcase - iOS App Boilerplate

A modern, production-ready iOS app built with SwiftUI to showcase your personal library projects with interactive demos and examples.

![Swift](https://img.shields.io/badge/Swift-5.9+-orange.svg)
![iOS](https://img.shields.io/badge/iOS-16.0+-blue.svg)
![SwiftUI](https://img.shields.io/badge/SwiftUI-4.0-green.svg)
![License](https://img.shields.io/badge/License-MIT-yellow.svg)

---

## ✨ Features

- 🚀 **Splash Screen** with backend API integration for loading initial configuration
- 📚 **Library List** with beautiful card-based design and search functionality
- 🔍 **Detailed Library View** with demos, installation instructions, and resource links
- 🎨 **Modern SwiftUI** interface following iOS Human Interface Guidelines
- 🏗️ **MVVM Architecture** for clean, testable, and maintainable code
- 🌐 **Networking Layer** with async/await support
- 🎭 **Mock Data Support** for development without a backend
- 🔄 **Pull-to-Refresh** functionality
- 📱 **iOS 16+** with latest SwiftUI features
- ♿ **Responsive Design** that works on all iPhone sizes

---

## 📋 Requirements

- macOS Ventura 13.0 or later
- Xcode 15.0 or later
- iOS 16.0+ (for deployment)
- Swift 5.9+

---

## 🚀 Installation & Setup

### Step 1: Clone the Repository

```bash
git clone https://github.com/xvictorxdart/claudeTest.git
cd claudeTest
```

### Step 2: Open in Xcode

You have two options to import this project into Xcode:

#### Option A: Create a New Xcode Project (Recommended)

1. Open Xcode
2. Click "Create New Project" or go to **File → New → Project**
3. Select **iOS → App**
4. Configure your project:
   - Product Name: `LibraryShowcase`
   - Team: Select your development team
   - Organization Identifier: `com.yourdomain` (or your preferred identifier)
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Storage: **None**
   - Uncheck "Include Tests" (optional)
5. Click **Next** and choose a location to save (you can save it temporarily)
6. Once the project is created, **close Xcode**

7. Now, copy the source files from this repository to your Xcode project:

```bash
# Navigate to your Xcode project directory
cd /path/to/your/LibraryShowcase

# Remove the default ContentView.swift and LibraryShowcaseApp.swift
rm LibraryShowcase/ContentView.swift
rm LibraryShowcase/LibraryShowcaseApp.swift

# Copy all source files from the cloned repository
cp -R /path/to/claudeTest/LibraryShowcase/* LibraryShowcase/
```

8. Open the Xcode project again:
```bash
open LibraryShowcase.xcodeproj
```

9. In Xcode, **right-click on the `LibraryShowcase` folder** in the Project Navigator
10. Select **"Add Files to LibraryShowcase..."**
11. Navigate to your project directory and select all the folders:
    - `App`
    - `Core`
    - `Models`
    - `ViewModels`
    - `Views`
    - `Config`
    - `Resources`
12. Make sure **"Copy items if needed"** is unchecked (files are already in place)
13. Make sure **"Create groups"** is selected
14. Click **Add**

#### Option B: Swift Package (Alternative)

If you prefer to use this as a Swift Package:

1. Open Xcode
2. Go to **File → Add Package Dependencies**
3. Enter the repository URL: `https://github.com/xvictorxdart/claudeTest.git`
4. Select the version or branch
5. Click **Add Package**

---

## 📱 Project Structure

```
LibraryShowcase/
├── App/
│   ├── LibraryShowcaseApp.swift       # App entry point (@main)
│   └── AppCoordinator.swift           # Navigation & state coordinator
│
├── Core/
│   ├── Networking/
│   │   ├── APIClient.swift            # Async HTTP client
│   │   ├── APIEndpoint.swift          # API endpoint definitions
│   │   └── NetworkError.swift         # Custom error types
│   └── Extensions/
│       ├── View+Extensions.swift      # SwiftUI view helpers
│       └── Color+Extensions.swift     # Color theme definitions
│
├── Models/
│   ├── Library.swift                  # Library model & sample data
│   └── AppConfig.swift                # Configuration model
│
├── ViewModels/
│   ├── SplashViewModel.swift          # Splash screen business logic
│   ├── HomeViewModel.swift            # Home screen business logic
│   └── LibraryDetailViewModel.swift   # Detail screen business logic
│
├── Views/
│   ├── Splash/
│   │   └── SplashView.swift           # Splash screen UI
│   ├── Home/
│   │   └── HomeView.swift             # Library list UI
│   ├── Detail/
│   │   ├── LibraryDetailView.swift    # Library detail UI
│   │   └── DemoView.swift             # Demo content UI
│   └── Components/
│       └── LibraryCardView.swift      # Reusable card component
│
├── Config/
│   └── AppConfiguration.swift         # Environment & app config
│
└── Resources/
    └── MockData.json                  # Sample data for testing
```

---

## ⚙️ Configuration

### Backend API Setup

1. Open `LibraryShowcase/Config/AppConfiguration.swift`
2. Update the `apiBaseURL` with your backend URL:

```swift
static let apiBaseURL: String = {
    #if DEBUG
    return "https://your-dev-api.example.com"  // Development
    #else
    return "https://your-api.example.com"       // Production
    #endif
}()
```

3. Toggle mock data usage:

```swift
static let useMockData: Bool = {
    #if DEBUG
    return true  // Use mock data during development
    #else
    return false // Use real API in production
    #endif
}()
```

### Expected API Endpoints

Your backend should implement these endpoints:

#### GET `/api/config`
Returns app configuration and library list:
```json
{
  "app_version": "1.0.0",
  "min_supported_version": "1.0.0",
  "libraries": [
    {
      "id": "1",
      "name": "SwiftUI Utils",
      "description": "Modern SwiftUI toolkit",
      "icon": "📱",
      "tags": ["SwiftUI", "UI", "Utils"],
      "version": "1.0.0",
      "author": "Your Name",
      "license": "MIT",
      "githubURL": "https://github.com/...",
      "documentationURL": "https://docs.example.com",
      "installationInstructions": "Swift Package Manager instructions...",
      "demoType": "code",
      "demoContent": {
        "title": "Quick Start",
        "description": "Example usage",
        "codeSnippets": [
          {
            "language": "swift",
            "code": "import SwiftUIUtils\n...",
            "description": "Basic example"
          }
        ]
      }
    }
  ],
  "featured_library_ids": ["1"],
  "update_message": null
}
```

#### GET `/api/libraries`
Returns array of all libraries (same format as libraries in config)

#### GET `/api/libraries/:id`
Returns single library details by ID

---

## 🎨 Customization

### Change App Name & Bundle Identifier

1. In Xcode, select the project in the Project Navigator
2. Select the `LibraryShowcase` target
3. In the **General** tab:
   - Update **Display Name** to your preferred app name
   - Update **Bundle Identifier** to your domain (e.g., `com.yourname.libraryshowcase`)

### Customize Colors

Edit `LibraryShowcase/Core/Extensions/Color+Extensions.swift`:

```swift
static var brandPrimaryFallback: Color {
    Color(red: 0.0, green: 0.478, blue: 1.0) // Change this
}
```

### Add App Icon

1. Add your app icon to `Assets.xcassets/AppIcon`
2. Xcode requires icons in multiple sizes (use a tool like [AppIcon Generator](https://appicon.co/))

### Modify Splash Screen

Edit `LibraryShowcase/Views/Splash/SplashView.swift` to customize:
- Logo/icon
- App name
- Background gradient colors
- Animation duration

---

## 🏃 Running the App

1. Select a simulator or connected device from the scheme selector
2. Press **⌘R** or click the ▶️ Play button
3. The app will build and launch

### First Launch

On first launch, the app will:
1. Show the splash screen
2. Attempt to fetch data from your backend (or use mock data)
3. Display the library list
4. Navigate to details when tapping a library

---

## 🧪 Testing

### Using Mock Data

By default, the app uses mock data in DEBUG mode. This allows you to:
- Develop without a backend
- Test the UI with sample data
- Demo the app instantly

Mock data is defined in:
- `LibraryShowcase/Models/Library.swift` (see `Library.samples`)
- `LibraryShowcase/Models/AppConfig.swift` (see `AppConfig.sample`)

### Testing with Real Backend

1. Set `useMockData = false` in `AppConfiguration.swift`
2. Ensure your backend is running and accessible
3. Update `apiBaseURL` to point to your backend
4. Run the app

---

## 📝 Usage Example

### Adding Your Own Libraries

1. If using a backend, update your API to return your libraries
2. If using mock data, edit `Library.samples` in `Library.swift`:

```swift
static let samples: [Library] = [
    Library(
        id: "unique-id",
        name: "Your Library Name",
        description: "Description of your library",
        icon: "📦", // Emoji icon
        tags: ["Tag1", "Tag2"],
        version: "1.0.0",
        author: "Your Name",
        license: "MIT",
        githubURL: "https://github.com/yourusername/repo",
        documentationURL: "https://docs.yourlib.com",
        installationInstructions: "pod 'YourLib'",
        demoType: .code,
        demoContent: DemoContent(
            title: "Example",
            description: "How to use",
            codeSnippets: [
                DemoContent.CodeSnippet(
                    language: "swift",
                    code: "let example = YourLib()",
                    description: "Basic usage"
                )
            ],
            imageURLs: nil,
            videoURL: nil
        )
    )
]
```

---

## 🏗️ Architecture

This project follows **MVVM (Model-View-ViewModel)** architecture:

- **Models**: Data structures (`Library`, `AppConfig`)
- **Views**: SwiftUI views (declarative UI)
- **ViewModels**: Business logic and state management
- **Networking**: Separate layer for API communication

### Data Flow

```
SplashView → SplashViewModel → APIClient → Backend
    ↓
AppCoordinator (receives config)
    ↓
HomeView → HomeViewModel (displays libraries)
    ↓
LibraryDetailView → LibraryDetailViewModel (shows details)
```

---

## 🔧 Troubleshooting

### Build Errors

**"Cannot find type 'Library' in scope"**
- Make sure all files are added to the target
- Check that files are in the correct folders
- Clean build folder: **⌘ + Shift + K**

**"Module not found"**
- Ensure all Swift files are added to the project
- Check target membership in File Inspector

### Runtime Issues

**App crashes on launch**
- Check that `LibraryShowcaseApp.swift` has the `@main` attribute
- Verify all required files are included in the build

**Network errors**
- Ensure `useMockData` is set to `true` for testing without backend
- Check that `apiBaseURL` is correct
- Verify network permissions in Info.plist (if using HTTP)

**UI not displaying correctly**
- Ensure iOS deployment target is 16.0+
- Check that device/simulator supports iOS 16+

---

## 📦 Dependencies

This project uses **zero external dependencies** - it's built entirely with native iOS frameworks:

- SwiftUI (UI framework)
- Foundation (Core utilities)
- URLSession (Networking)

---

## 🚀 Next Steps

### Recommended Enhancements

- [ ] Add unit tests for ViewModels
- [ ] Implement UI tests
- [ ] Add caching layer for offline support
- [ ] Implement favorites/bookmarks
- [ ] Add search filters and sorting
- [ ] Support for iPad with split view
- [ ] Dark mode optimization
- [ ] Accessibility improvements
- [ ] Localization support
- [ ] Analytics integration

### Backend Development

Consider creating a backend with:
- REST API (Node.js, Python, Go, etc.)
- Database (PostgreSQL, MongoDB, etc.)
- Authentication (if needed)
- CDN for images/videos

---

## 📄 License

This project is available under the MIT License. See LICENSE file for more info.

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 💬 Support

If you have any questions or run into issues:

1. Check the [Troubleshooting](#-troubleshooting) section
2. Review the code comments in the source files
3. Open an issue on GitHub

---

## 🙏 Acknowledgments

- Built with SwiftUI and modern iOS development practices
- Designed following Apple's Human Interface Guidelines
- Architecture inspired by clean code principles

---

## 📸 Screenshots

*Add screenshots of your app here once it's running!*

---

**Happy Coding! 🎉**

Made with ❤️ using SwiftUI
