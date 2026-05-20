# Contributing to Hamza Ko Batayen

Thank you for your interest in contributing! This document provides guidelines for contributing to the project.

## 🤝 How to Contribute

### Reporting Bugs

If you find a bug, please create an issue with:
- Clear title and description
- Steps to reproduce
- Expected vs actual behavior
- Screenshots if applicable
- Device and OS information
- Flutter and Firebase versions

### Suggesting Features

Feature requests are welcome! Please include:
- Clear description of the feature
- Use case and benefits
- Possible implementation approach
- Mockups or examples if applicable

### Pull Requests

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make your changes**
   - Follow the code style guidelines
   - Add comments for complex logic
   - Update documentation if needed

4. **Test your changes**
   - Test on Android and iOS
   - Test as both Reporter and Admin
   - Verify Firebase integration

5. **Commit your changes**
   ```bash
   git commit -m "Add: Brief description of changes"
   ```

6. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

7. **Create a Pull Request**
   - Provide clear description
   - Reference related issues
   - Add screenshots/videos if UI changes

## 📝 Code Style Guidelines

### Dart/Flutter
- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart)
- Use `flutter format` before committing
- Use meaningful variable names
- Add comments for complex logic
- Keep functions small and focused

### File Organization
```
lib/
├── models/        # Data models
├── services/      # Business logic
├── screens/       # UI screens
├── widgets/       # Reusable widgets
└── utils/         # Helper functions
```

### Naming Conventions
- Classes: `PascalCase`
- Variables: `camelCase`
- Constants: `UPPER_SNAKE_CASE`
- Files: `snake_case.dart`

## 🧪 Testing

- Write unit tests for services
- Write widget tests for UI components
- Test on multiple devices
- Test offline functionality
- Test with different user roles

## 📚 Documentation

- Update README.md for new features
- Add comments to complex code
- Update FEATURES.md for new capabilities
- Update CHANGELOG.md

## 🔒 Security

- Never commit API keys or secrets
- Use environment variables
- Follow Firebase security best practices
- Report security issues privately

## 💬 Communication

- Be respectful and constructive
- Ask questions if unclear
- Provide context in discussions
- Help others when possible

## 📄 License

By contributing, you agree that your contributions will be licensed under the MIT License.

## 🙏 Thank You!

Your contributions make this project better for everyone!
