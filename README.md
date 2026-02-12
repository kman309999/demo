# Charlotte's Web

A modern iOS application built with Swift and UIKit, featuring Claude's signature design aesthetic and a clean architecture.

## Features

- **Claude Theme Design**: Warm beige aesthetic with signature orange accents
- **Modern Swift UI**: Programmatic UI using UIKit with Auto Layout
- **Scene-based Architecture**: Multi-window support using SceneDelegate
- **Clean Code**: Well-organized project structure following iOS best practices
- **Comprehensive Testing**: Unit tests with XCTest framework
- **CI/CD Ready**: GitHub Actions workflow for automated building and testing
- **Dependency Management**: CocoaPods integration for third-party libraries

## Requirements

- **iOS**: 15.0+
- **Xcode**: 14.0+
- **Swift**: 5.7+
- **CocoaPods**: 1.11.0+

## Installation

### 1. Clone the Repository

```bash
git clone https://github.com/kman309999/demo.git
cd demo
```

### 2. Install Dependencies

Make sure you have CocoaPods installed:

```bash
sudo gem install cocoapods
```

Install project dependencies:

```bash
pod install
```

### 3. Open in Xcode

**Important**: After running `pod install`, always open the `.xcworkspace` file, NOT the `.xcodeproj`:

```bash
open DemoApp.xcworkspace
```

### 4. Set Up Xcode Project (First Time Setup)

If you cloned this repository and don't have an `.xcodeproj` file yet, you'll need to create the Xcode project:

1. Open Xcode
2. File → New → Project
3. Select "iOS" → "App"
4. Configure:
   - Product Name: `DemoApp`
   - Organization Identifier: `com.yourcompany`
   - Interface: `Storyboard`
   - Language: `Swift`
   - Save in the repository root directory
5. Delete the auto-generated files (AppDelegate.swift, ViewController.swift, etc.) as they already exist in the `DemoApp/` folder
6. Add the existing files to your project:
   - Right-click the project navigator → "Add Files to DemoApp"
   - Select all files from the `DemoApp/` folder
   - Check "Copy items if needed"
7. Add the test target:
   - Right-click the project navigator → "Add Files to DemoApp"
   - Select all files from the `DemoAppTests/` folder
8. Run `pod install` to generate the workspace

## Project Structure

```
demo/
├── DemoApp/                    # Main application code
│   ├── AppDelegate.swift       # App lifecycle management
│   ├── SceneDelegate.swift     # Scene lifecycle and window management
│   ├── ViewController.swift    # Main view controller
│   └── Info.plist             # App configuration
├── DemoAppTests/              # Unit tests
│   ├── DemoAppTests.swift     # Test cases
│   └── Info.plist            # Test configuration
├── .github/
│   └── workflows/
│       └── ios.yml           # GitHub Actions CI/CD workflow
├── Podfile                   # CocoaPods dependencies
├── .gitignore               # Git ignore rules
└── README.md                # This file
```

## Usage

### Running the App

1. Open `DemoApp.xcworkspace` in Xcode
2. Select a simulator or device
3. Press `Cmd + R` to build and run

### Running Tests

Run tests from Xcode:
```
Cmd + U
```

Or from the command line:
```bash
xcodebuild test \
  -workspace DemoApp.xcworkspace \
  -scheme DemoApp \
  -destination 'platform=iOS Simulator,name=iPhone 15'
```

## Development

### Adding New Dependencies

1. Add the pod to your `Podfile`:
```ruby
pod 'NewPodName', '~> 1.0'
```

2. Install the new dependency:
```bash
pod install
```

### Code Style

This project follows Swift best practices:
- Use meaningful variable and function names
- Follow the [Swift API Design Guidelines](https://swift.org/documentation/api-design-guidelines/)
- Keep functions small and focused
- Use extensions to organize code
- Add comments for complex logic

### Testing Guidelines

- Write unit tests for business logic
- Aim for high test coverage on critical paths
- Use descriptive test names following the pattern: `test[MethodName][Scenario][ExpectedResult]`
- Follow the Given-When-Then pattern in test structure

## CI/CD

This project includes a GitHub Actions workflow that automatically:

1. **Builds** the project on every push and pull request
2. **Runs tests** to ensure code quality
3. **Lints code** with SwiftLint (optional)
4. **Uploads test results** as artifacts

The workflow runs on macOS with the latest stable Xcode version.

## Architecture

### App Entry Point
- **AppDelegate**: Handles app-level lifecycle events
- **SceneDelegate**: Manages window and scene lifecycle (iOS 13+)

### UI Layer
- **Programmatic UI**: All UI is created in code using UIKit
- **Auto Layout**: Constraints defined programmatically
- **No Storyboards**: For better code review and merge conflict resolution

### Testing
- **XCTest Framework**: Apple's native testing framework
- **Unit Tests**: Focus on business logic and view controller behavior
- **Test Target**: Separate test bundle with full access to app code

## Common Tasks

### Building for Release

```bash
xcodebuild archive \
  -workspace DemoApp.xcworkspace \
  -scheme DemoApp \
  -archivePath ./build/DemoApp.xcarchive
```

### Cleaning Build Artifacts

```bash
# Clean derived data
rm -rf ~/Library/Developer/Xcode/DerivedData

# Clean pods
rm -rf Pods/
pod install
```

### Updating Dependencies

```bash
pod update
```

## Troubleshooting

### "No such module" errors
- Make sure you opened `.xcworkspace` not `.xcodeproj`
- Run `pod install` to ensure all dependencies are installed
- Clean build folder: `Cmd + Shift + K`

### Build failures after pulling changes
- Run `pod install` to update dependencies
- Clean derived data: `Cmd + Shift + Option + K`

### Simulator issues
- Reset simulator: Device → Erase All Content and Settings
- Restart Xcode
- Restart your Mac

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is available for personal and educational use.

## Contact

Project Link: [https://github.com/kman309999/demo](https://github.com/kman309999/demo)

---

Built with ❤️ using Swift and UIKit
