import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../models/app_user.dart';
import '../models/ticket.dart';
import '../utils/constants.dart';
import '../widgets/ticket_card.dart';
import 'create_ticket_screen.dart';
import 'ticket_detail_screen.dart';
import 'reports_screen.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _authService = AuthService();
  final _firestoreService = FirestoreService();
  AppUser? _currentUser;
  String? _selectedStatus;
  String? _selectedLocation;
  String? _selectedCategory;
  String? _selectedPriority;

  @override
  void initState() {
    super.initState();
    _loadCurrentUser();
  }

  Future<void> _loadCurrentUser() async {
    final user = await _authService.getCurrentAppUser();
    setState(() => _currentUser = user);
  }

  @override
  Widget build(BuildContext context) {
    if (_currentUser == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            const Text(AppStrings.appName),
            Text(
              _currentUser!.isAdmin ? 'Admin Dashboard' : 'My Tickets',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          if (_currentUser!.isAdmin)
            IconButton(
              icon: const Icon(Icons.assessment),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const ReportsScreen()),
                );
              },
            ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => SettingsScreen(currentUser: _currentUser!),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Summary Cards
          _buildSummaryCards(),

          // Filters
          _buildFilters(),

          // Tickets List
          Expanded(
            child: _buildTicketsList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => CreateTicketScreen(currentUser: _currentUser!),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.createTicket),
      ),
    );
  }

  Widget _buildSummaryCards() {
    return StreamBuilder<List<Ticket>>(
      stream: _currentUser!.isAdmin
          ? _firestoreService.streamAllTickets()
          : _firestoreService.streamUserTickets(_currentUser!.uid),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox.shrink();
        }

        final tickets = snapshot.data!;
        final openCount =
            tickets.where((t) => t.status == TicketStatus.open).length;
        final inProgressCount =
            tickets.where((t) => t.status == TicketStatus.inProgress).length;
        final resolvedCount =
            tickets.where((t) => t.status == TicketStatus.resolved).length;

        return Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  'Open',
                  openCount,
                  AppColors.statusOpen,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildSummaryCard(
                  'In Progress',
                  inProgressCount,
                  AppColors.statusInProgress,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildSummaryCard(
                  'Resolved',
                  resolvedCount,
                  AppColors.statusResolved,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSummaryCard(String label, int count, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              count.toString(),
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _buildFilterChip(
            'All',
            _selectedStatus == null,
            () => setState(() => _selectedStatus = null),
          ),
          _buildFilterChip(
            'Open',
            _selectedStatus == TicketStatus.open,
            () => setState(() => _selectedStatus = TicketStatus.open),
          ),
          _buildFilterChip(
            'In Progress',
            _selectedStatus == TicketStatus.inProgress,
            () => setState(() => _selectedStatus = TicketStatus.inProgress),
          ),
          _buildFilterChip(
            'Resolved',
            _selectedStatus == TicketStatus.resolved,
            () => setState(() => _selectedStatus = TicketStatus.resolved),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool selected, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
      ),
    );
  }

  Widget _buildTicketsList() {
    return StreamBuilder<List<Ticket>>(
      stream: _currentUser!.isAdmin
          ? _firestoreService.streamAllTickets()
          : _firestoreService.streamUserTickets(_currentUser!.uid),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.inbox, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text('No tickets found'),
              ],
            ),
          );
        }

        var tickets = snapshot.data!;

        // Apply filters
        if (_selectedStatus != null) {
          tickets = tickets.where((t) => t.status == _selectedStatus).toList();
        }

        return ListView.builder(
          itemCount: tickets.length,
          itemBuilder: (context, index) {
            final ticket = tickets[index];
            return TicketCard(
              ticket: ticket,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => TicketDetailScreen(
                      ticket: ticket,
                      currentUser: _currentUser!,
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
