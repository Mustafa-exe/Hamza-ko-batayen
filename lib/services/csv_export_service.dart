import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/ticket.dart';
import '../utils/date_utils.dart';

class CSVExportService {
  // Export tickets to CSV
  Future<void> exportTicketsToCSV(
    List<Ticket> tickets, {
    String? fileName,
  }) async {
    try {
      // Prepare CSV data
      final List<List<dynamic>> rows = [];

      // Add header
      rows.add([
        'Ticket ID',
        'Location',
        'Category',
        'Description',
        'Priority',
        'Status',
        'Reported By',
        'Created At',
        'Resolved By',
        'Resolution Notes',
        'Resolved At',
        'Time to Resolve',
      ]);

      // Add ticket data
      for (final ticket in tickets) {
        rows.add([
          ticket.ticketId,
          ticket.location,
          ticket.category,
          ticket.issueDescription,
          ticket.priority,
          ticket.status,
          ticket.reportedBy,
          AppDateUtils.formatDateTime(ticket.createdAt),
          ticket.resolvedBy ?? '',
          ticket.resolutionNotes ?? '',
          ticket.resolvedAt != null
              ? AppDateUtils.formatDateTime(ticket.resolvedAt!)
              : '',
          ticket.resolvedAt != null
              ? AppDateUtils.calculateTimeToResolve(
                  ticket.createdAt,
                  ticket.resolvedAt!,
                )
              : '',
        ]);
      }

      // Convert to CSV
      final csv = const ListToCsvConverter().convert(rows);

      // Get temporary directory
      final directory = await getTemporaryDirectory();
      final path = '${directory.path}/${fileName ?? _getDefaultFileName()}';

      // Write to file
      final file = File(path);
      await file.writeAsString(csv);

      // Share file
      await Share.shareXFiles(
        [XFile(path)],
        subject: 'Hamza Ko Batayen - Ticket Report',
      );
    } catch (e) {
      throw Exception('Failed to export CSV: $e');
    }
  }

  // Get default file name
  String _getDefaultFileName() {
    final now = DateTime.now();
    final dateStr = AppDateUtils.formatDate(now).replaceAll(' ', '_');
    return 'HKB_Report_$dateStr.csv';
  }

  // Export with filters
  Future<void> exportFilteredTickets(
    List<Ticket> allTickets, {
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    List<Ticket> filteredTickets = allTickets;

    // Filter by status
    if (status != null) {
      filteredTickets =
          filteredTickets.where((t) => t.status == status).toList();
    }

    // Filter by date range
    if (startDate != null) {
      filteredTickets =
          filteredTickets.where((t) => t.createdAt.isAfter(startDate)).toList();
    }
    if (endDate != null) {
      filteredTickets =
          filteredTickets.where((t) => t.createdAt.isBefore(endDate)).toList();
    }

    await exportTicketsToCSV(filteredTickets);
  }
}
