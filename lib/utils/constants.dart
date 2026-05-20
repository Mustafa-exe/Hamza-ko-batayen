import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF2196F3);
  static const Color secondary = Color(0xFF03A9F4);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);
  
  // Status colors
  static const Color statusOpen = Color(0xFFFFC107);
  static const Color statusInProgress = Color(0xFF2196F3);
  static const Color statusResolved = Color(0xFF4CAF50);
  static const Color statusClosed = Color(0xFFF44336);
}

class AppStrings {
  static const String appName = 'Hamza Ko Batayen';
  static const String appNameUrdu = 'حمزہ کو بتائیں';
  
  // Auth
  static const String login = 'Login';
  static const String register = 'Register';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String displayName = 'Display Name';
  static const String signInWithGoogle = 'Sign in with Google';
  static const String dontHaveAccount = "Don't have an account?";
  static const String alreadyHaveAccount = 'Already have an account?';
  
  // Ticket
  static const String createTicket = 'Create Ticket';
  static const String ticketDetails = 'Ticket Details';
  static const String location = 'Location';
  static const String category = 'Category';
  static const String description = 'Description';
  static const String priority = 'Priority';
  static const String status = 'Status';
  static const String attachPhotos = 'Attach Photos';
  static const String submit = 'Submit';
  
  // Priority
  static const String low = 'Low';
  static const String medium = 'Medium';
  static const String high = 'High';
  static const String critical = 'Critical';
  
  // Status
  static const String open = 'Open';
  static const String inProgress = 'In Progress';
  static const String resolved = 'Resolved';
  static const String closed = 'Closed';
  
  // Dashboard
  static const String myTickets = 'My Tickets';
  static const String allTickets = 'All Tickets';
  static const String filterBy = 'Filter By';
  static const String sortBy = 'Sort By';
  
  // Reports
  static const String exportCSV = 'Export CSV';
  static const String reports = 'Reports';
  
  // Settings
  static const String settings = 'Settings';
  static const String manageLocations = 'Manage Locations';
  static const String manageCategories = 'Manage Categories';
  static const String darkMode = 'Dark Mode';
  static const String signOut = 'Sign Out';
}

class TicketStatus {
  static const String open = 'open';
  static const String inProgress = 'inProgress';
  static const String resolved = 'resolved';
  static const String closed = 'closed';
  
  static Color getColor(String status) {
    switch (status) {
      case open:
        return AppColors.statusOpen;
      case inProgress:
        return AppColors.statusInProgress;
      case resolved:
        return AppColors.statusResolved;
      case closed:
        return AppColors.statusClosed;
      default:
        return Colors.grey;
    }
  }
  
  static String getLabel(String status) {
    switch (status) {
      case open:
        return AppStrings.open;
      case inProgress:
        return AppStrings.inProgress;
      case resolved:
        return AppStrings.resolved;
      case closed:
        return AppStrings.closed;
      default:
        return status;
    }
  }
}

class TicketPriority {
  static const String low = 'low';
  static const String medium = 'medium';
  static const String high = 'high';
  static const String critical = 'critical';
  
  static Color getColor(String priority) {
    switch (priority) {
      case low:
        return Colors.green;
      case medium:
        return Colors.orange;
      case high:
        return Colors.deepOrange;
      case critical:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
  
  static String getLabel(String priority) {
    switch (priority) {
      case low:
        return AppStrings.low;
      case medium:
        return AppStrings.medium;
      case high:
        return AppStrings.high;
      case critical:
        return AppStrings.critical;
      default:
        return priority;
    }
  }
}

class UserRole {
  static const String admin = 'admin';
  static const String reporter = 'reporter';
}
