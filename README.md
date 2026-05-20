# Hamza Ko Batayen (حمزہ کو بتائیں)

A smart, real-time facility issue ticketing system for educational institutions built with Flutter and Firebase.

## 🔥 Features

### For All Users
- **Firebase Authentication**: Email/Password and Google Sign-In
- **Create Tickets**: Report issues with location, category, description, priority, and photo attachments
- **Real-time Updates**: Live ticket status updates using Firestore streams
- **Push Notifications**: Get notified about ticket status changes via FCM
- **Photo Attachments**: Upload multiple photos from gallery or camera

### For Admins (Hamza)
- **Dashboard**: View all tickets across all locations
- **Ticket Management**: Update ticket status (Open → In Progress → Resolved → Closed)
- **Resolution Notes**: Add detailed resolution information
- **Reports & Analytics**: Visual charts showing ticket distribution
- **CSV Export**: Export tickets with filters (All/Open/Resolved)
- **Configuration**: Manage locations, categories, and user roles
- **User Management**: Assign admin/reporter roles to users

## 📱 Tech Stack

- **Frontend**: Flutter 3.0+
- **Backend**: Firebase
  - Firebase Auth (Authentication)
  - Cloud Firestore (Real-time Database)
  - Firebase Storage (Photo Storage)
  - Firebase Cloud Messaging (Push Notifications)
  - Firebase Analytics (Usage Tracking)

## 🚀 Getting Started

### Prerequisites

1. Flutter SDK (3.0 or higher)
2. Firebase account
3. Android Studio / VS Code with Flutter extensions

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd hamza_ko_batayen
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   
   a. Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/)
   
   b. Enable the following services:
      - Authentication (Email/Password & Google Sign-In)
      - Cloud Firestore
      - Firebase Storage
      - Firebase Cloud Messaging
   
   c. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```
   
   d. Configure Firebase for your Flutter app:
   ```bash
   flutterfire configure
   ```
   
   e. This will generate `firebase_options.dart` with your Firebase configuration

4. **Firestore Security Rules**
   
   Copy the security rules from `firestore.rules` to your Firebase Console:
   - Go to Firestore Database → Rules
   - Paste the rules and publish

5. **Initialize Firestore Data**
   
   Create the following documents in Firestore:
   
   **Collection: `config`**
   - Document ID: `locations`
     ```json
     {
       "list": ["Lab 1", "Lab 2", "Class A", "Class B", "Office"]
     }
     ```
   
   - Document ID: `categories`
     ```json
     {
       "list": ["Electrical", "Hardware", "Network", "Furniture", "AC/Heating"]
     }
     ```

6. **Create First Admin User**
   
   After registering your first user, manually update their role in Firestore:
   - Go to Firestore → `users` collection
   - Find your user document
   - Change `role` field from `"reporter"` to `"admin"`

7. **Run the app**
   ```bash
   flutter run
   ```

## 📂 Project Structure

```
lib/
├── main.dart                      # App entry point
├── firebase_options.dart          # Firebase configuration
├── models/
│   ├── ticket.dart               # Ticket data model
│   └── app_user.dart             # User data model
├── services/
│   ├── auth_service.dart         # Authentication logic
│   ├── firestore_service.dart    # Firestore operations
│   ├── storage_service.dart      # Firebase Storage operations
│   ├── fcm_service.dart          # Push notifications
│   └── csv_export_service.dart   # CSV export functionality
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart     # Login page
│   │   └── register_screen.dart  # Registration page
│   ├── dashboard_screen.dart     # Main dashboard
│   ├── create_ticket_screen.dart # Create new ticket
│   ├── ticket_detail_screen.dart # Ticket details & resolution
│   ├── reports_screen.dart       # Analytics & CSV export
│   └── settings_screen.dart      # Settings & admin panel
├── widgets/
│   ├── ticket_card.dart          # Ticket list item
│   ├── status_badge.dart         # Status indicator
│   └── priority_chip.dart        # Priority indicator
└── utils/
    ├── constants.dart            # App constants & colors
    └── date_utils.dart           # Date formatting utilities
```

## 🔐 Firestore Security Rules

The app uses role-based security rules:
- **Reporters** can create tickets and view their own tickets
- **Admins** can view and update all tickets
- Only admins can modify configuration (locations/categories)

See `firestore.rules` for complete security rules.

## 📊 Data Models

### Ticket
```dart
{
  ticketId: String,
  location: String,
  category: String,
  issueDescription: String,
  priority: String (low|medium|high|critical),
  status: String (open|inProgress|resolved|closed),
  reportedBy: String,
  reportedByUid: String,
  photoUrls: List<String>,
  createdAt: Timestamp,
  updatedAt: Timestamp,
  resolvedBy: String?,
  resolvedByUid: String?,
  resolutionNotes: String?,
  resolvedAt: Timestamp?
}
```

### User
```dart
{
  uid: String,
  displayName: String,
  email: String,
  role: String (admin|reporter),
  fcmToken: String?,
  createdAt: Timestamp
}
```

## 🔔 Push Notifications

### Setup FCM (Optional but Recommended)

1. **Android Setup**
   - Download `google-services.json` from Firebase Console
   - Place it in `android/app/`

2. **iOS Setup**
   - Download `GoogleService-Info.plist` from Firebase Console
   - Add it to your Xcode project

3. **Cloud Functions** (Optional)
   
   For automatic notifications, deploy the Cloud Functions:
   ```bash
   cd functions
   npm install
   firebase deploy --only functions
   ```

## 📈 Features Roadmap

- [x] User authentication (Email & Google)
- [x] Create and view tickets
- [x] Real-time updates
- [x] Photo attachments
- [x] Admin dashboard
- [x] Ticket resolution workflow
- [x] Reports and analytics
- [x] CSV export
- [x] Push notifications
- [ ] Dark mode toggle
- [ ] Multi-language support (English/Urdu)
- [ ] Ticket comments/chat
- [ ] Email notifications
- [ ] Advanced filtering and search
- [ ] Ticket assignment to specific admins

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License.

## 👨‍💻 Author

Built with ❤️ for educational institutions

## 📞 Support

For issues and questions, please create an issue in the repository.
