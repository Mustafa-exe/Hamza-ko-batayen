import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/ticket.dart';
import '../services/firestore_service.dart';
import '../services/csv_export_service.dart';
import '../utils/constants.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final _firestoreService = FirestoreService();
  final _csvExportService = CSVExportService();
  String _exportFilter = 'all';
  bool _isExporting = false;

  Future<void> _exportCSV(List<Ticket> tickets) async {
    setState(() => _isExporting = true);

    try {
      List<Ticket> filteredTickets = tickets;

      switch (_exportFilter) {
        case 'open':
          filteredTickets =
              tickets.where((t) => t.status == TicketStatus.open).toList();
          break;
        case 'resolved':
          filteredTickets =
              tickets.where((t) => t.status == TicketStatus.resolved).toList();
          break;
        case 'all':
        default:
          filteredTickets = tickets;
      }

      await _csvExportService.exportTicketsToCSV(filteredTickets);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('CSV exported successfully!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to export CSV: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isExporting = false);
      }
    }
  }

  void _showExportDialog(List<Ticket> tickets) {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text(AppStrings.exportCSV),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioListTile<String>(
                    title: const Text('All Tickets'),
                    value: 'all',
                    groupValue: _exportFilter,
                    onChanged: (value) {
                      setDialogState(() => _exportFilter = value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text('Open Only'),
                    value: 'open',
                    groupValue: _exportFilter,
                    onChanged: (value) {
                      setDialogState(() => _exportFilter = value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text('Resolved Only'),
                    value: 'resolved',
                    groupValue: _exportFilter,
                    onChanged: (value) {
                      setDialogState(() => _exportFilter = value!);
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    _exportCSV(tickets);
                  },
                  child: const Text('Export'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.reports),
      ),
      body: StreamBuilder<List<Ticket>>(
        stream: _firestoreService.streamAllTickets(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No tickets found'));
          }

          final tickets = snapshot.data!;
          final openCount =
              tickets.where((t) => t.status == TicketStatus.open).length;
          final inProgressCount =
              tickets.where((t) => t.status == TicketStatus.inProgress).length;
          final resolvedCount =
              tickets.where((t) => t.status == TicketStatus.resolved).length;
          final closedCount =
              tickets.where((t) => t.status == TicketStatus.closed).length;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Summary Cards
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        'Total',
                        tickets.length.toString(),
                        Colors.blue,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildStatCard(
                        'Open',
                        openCount.toString(),
                        AppColors.statusOpen,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        'In Progress',
                        inProgressCount.toString(),
                        AppColors.statusInProgress,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildStatCard(
                        'Resolved',
                        resolvedCount.toString(),
                        AppColors.statusResolved,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Status Chart
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Status Distribution',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 200,
                          child: PieChart(
                            PieChartData(
                              sections: [
                                PieChartSectionData(
                                  value: openCount.toDouble(),
                                  title: 'Open\n$openCount',
                                  color: AppColors.statusOpen,
                                  radius: 80,
                                ),
                                PieChartSectionData(
                                  value: inProgressCount.toDouble(),
                                  title: 'In Progress\n$inProgressCount',
                                  color: AppColors.statusInProgress,
                                  radius: 80,
                                ),
                                PieChartSectionData(
                                  value: resolvedCount.toDouble(),
                                  title: 'Resolved\n$resolvedCount',
                                  color: AppColors.statusResolved,
                                  radius: 80,
                                ),
                                PieChartSectionData(
                                  value: closedCount.toDouble(),
                                  title: 'Closed\n$closedCount',
                                  color: AppColors.statusClosed,
                                  radius: 80,
                                ),
                              ],
                              sectionsSpace: 2,
                              centerSpaceRadius: 0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Priority Distribution
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Priority Distribution',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildPriorityBar(
                          'Critical',
                          tickets
                              .where((t) => t.priority == TicketPriority.critical)
                              .length,
                          tickets.length,
                          Colors.red,
                        ),
                        _buildPriorityBar(
                          'High',
                          tickets
                              .where((t) => t.priority == TicketPriority.high)
                              .length,
                          tickets.length,
                          Colors.deepOrange,
                        ),
                        _buildPriorityBar(
                          'Medium',
                          tickets
                              .where((t) => t.priority == TicketPriority.medium)
                              .length,
                          tickets.length,
                          Colors.orange,
                        ),
                        _buildPriorityBar(
                          'Low',
                          tickets
                              .where((t) => t.priority == TicketPriority.low)
                              .length,
                          tickets.length,
                          Colors.green,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Export button
                FilledButton.icon(
                  onPressed: _isExporting
                      ? null
                      : () => _showExportDialog(tickets),
                  icon: _isExporting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.download),
                  label: const Text(AppStrings.exportCSV),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriorityBar(String label, int count, int total, Color color) {
    final percentage = total > 0 ? (count / total) : 0.0;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label),
              Text('$count (${(percentage * 100).toStringAsFixed(1)}%)'),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: percentage,
            backgroundColor: Colors.grey[300],
            color: color,
            minHeight: 8,
          ),
        ],
      ),
    );
  }
}
