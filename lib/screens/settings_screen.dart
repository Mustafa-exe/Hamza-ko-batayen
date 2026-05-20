import 'package:flutter/material.dart';
import '../models/app_user.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../utils/constants.dart';
import 'auth/login_screen.dart';

class SettingsScreen extends StatefulWidget {
  final AppUser currentUser;

  const SettingsScreen({
    super.key,
    required this.currentUser,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _authService = AuthService();
  final _firestoreService = FirestoreService();

  Future<void> _signOut() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Sign Out'),
          content: const Text('Are you sure you want to sign out?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Sign Out'),
            ),
          ],
        );
      },
    );

    if (confirm == true && mounted) {
      await _authService.signOut();
      if (mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
        );
      }
    }
  }

  void _manageLocations() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const ManageConfigScreen(
          title: 'Manage Locations',
          configKey: 'locations',
        ),
      ),
    );
  }

  void _manageCategories() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const ManageConfigScreen(
          title: 'Manage Categories',
          configKey: 'categories',
        ),
      ),
    );
  }

  void _manageUsers() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ManageUsersScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.settings),
      ),
      body: ListView(
        children: [
          // User Info
          ListTile(
            leading: CircleAvatar(
              child: Text(widget.currentUser.displayName[0].toUpperCase()),
            ),
            title: Text(widget.currentUser.displayName),
            subtitle: Text(widget.currentUser.email),
            trailing: Chip(
              label: Text(
                widget.currentUser.isAdmin ? 'Admin' : 'Reporter',
                style: const TextStyle(fontSize: 12),
              ),
            ),
          ),
          const Divider(),

          // Admin Settings
          if (widget.currentUser.isAdmin) ...[
            const ListTile(
              title: Text(
                'Admin Settings',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text(AppStrings.manageLocations),
              trailing: const Icon(Icons.chevron_right),
              onTap: _manageLocations,
            ),
            ListTile(
              leading: const Icon(Icons.category),
              title: const Text(AppStrings.manageCategories),
              trailing: const Icon(Icons.chevron_right),
              onTap: _manageCategories,
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Manage Users'),
              trailing: const Icon(Icons.chevron_right),
              onTap: _manageUsers,
            ),
            const Divider(),
          ],

          // General Settings
          const ListTile(
            title: Text(
              'General',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: AppStrings.appName,
                applicationVersion: '1.0.0',
                applicationLegalese: '© 2025 Hamza Ko Batayen',
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text(
              AppStrings.signOut,
              style: TextStyle(color: Colors.red),
            ),
            onTap: _signOut,
          ),
        ],
      ),
    );
  }
}

// Manage Config Screen (Locations/Categories)
class ManageConfigScreen extends StatefulWidget {
  final String title;
  final String configKey;

  const ManageConfigScreen({
    super.key,
    required this.title,
    required this.configKey,
  });

  @override
  State<ManageConfigScreen> createState() => _ManageConfigScreenState();
}

class _ManageConfigScreenState extends State<ManageConfigScreen> {
  final _firestoreService = FirestoreService();
  final _textController = TextEditingController();
  List<String> _items = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _loadItems() async {
    setState(() => _isLoading = true);
    try {
      final items = widget.configKey == 'locations'
          ? await _firestoreService.getLocations()
          : await _firestoreService.getCategories();
      setState(() {
        _items = items;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _saveItems() async {
    try {
      if (widget.configKey == 'locations') {
        await _firestoreService.updateLocations(_items);
      } else {
        await _firestoreService.updateCategories(_items);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Saved successfully!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save: $e')),
        );
      }
    }
  }

  void _addItem() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Item'),
          content: TextField(
            controller: _textController,
            decoration: const InputDecoration(
              hintText: 'Enter name',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (_textController.text.trim().isNotEmpty) {
                  setState(() {
                    _items.add(_textController.text.trim());
                    _textController.clear();
                  });
                  Navigator.of(context).pop();
                  _saveItems();
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  void _deleteItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
    _saveItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _items.isEmpty
              ? const Center(child: Text('No items found'))
              : ReorderableListView.builder(
                  itemCount: _items.length,
                  onReorder: (oldIndex, newIndex) {
                    setState(() {
                      if (newIndex > oldIndex) {
                        newIndex -= 1;
                      }
                      final item = _items.removeAt(oldIndex);
                      _items.insert(newIndex, item);
                    });
                    _saveItems();
                  },
                  itemBuilder: (context, index) {
                    return ListTile(
                      key: ValueKey(_items[index]),
                      title: Text(_items[index]),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteItem(index),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addItem,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// Manage Users Screen
class ManageUsersScreen extends StatelessWidget {
  const ManageUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Users'),
      ),
      body: StreamBuilder<List<AppUser>>(
        stream: firestoreService.streamAllUsers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No users found'));
          }

          final users = snapshot.data!;

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return ListTile(
                leading: CircleAvatar(
                  child: Text(user.displayName[0].toUpperCase()),
                ),
                title: Text(user.displayName),
                subtitle: Text(user.email),
                trailing: DropdownButton<String>(
                  value: user.role,
                  items: const [
                    DropdownMenuItem(
                      value: UserRole.reporter,
                      child: Text('Reporter'),
                    ),
                    DropdownMenuItem(
                      value: UserRole.admin,
                      child: Text('Admin'),
                    ),
                  ],
                  onChanged: (newRole) async {
                    if (newRole != null) {
                      await firestoreService.updateUserRole(user.uid, newRole);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Updated ${user.displayName} to $newRole'),
                          ),
                        );
                      }
                    }
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
