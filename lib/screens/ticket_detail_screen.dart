import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/ticket.dart';
import '../models/app_user.dart';
import '../services/firestore_service.dart';
import '../utils/constants.dart';
import '../utils/date_utils.dart';
import '../widgets/status_badge.dart';
import '../widgets/priority_chip.dart';

class TicketDetailScreen extends StatefulWidget {
  final Ticket ticket;
  final AppUser currentUser;

  const TicketDetailScreen({
    super.key,
    required this.ticket,
    required this.currentUser,
  });

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  final _firestoreService = FirestoreService();
  final _resolutionNotesController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _resolutionNotesController.dispose();
    super.dispose();
  }

  Future<void> _updateStatus(String newStatus) async {
    setState(() => _isLoading = true);

    try {
      final updates = <String, dynamic>{
        'status': newStatus,
      };

      if (newStatus == TicketStatus.resolved) {
        updates['resolvedBy'] = widget.currentUser.displayName;
        updates['resolvedByUid'] = widget.currentUser.uid;
        updates['resolvedAt'] = DateTime.now();
        
        if (_resolutionNotesController.text.isNotEmpty) {
          updates['resolutionNotes'] = _resolutionNotesController.text.trim();
        }
      }

      await _firestoreService.updateTicket(widget.ticket.ticketId, updates);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Status updated successfully!')),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update status: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showStatusUpdateDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Update Status'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('Open'),
                leading: Radio<String>(
                  value: TicketStatus.open,
                  groupValue: widget.ticket.status,
                  onChanged: (value) {
                    Navigator.of(context).pop();
                    _updateStatus(value!);
                  },
                ),
              ),
              ListTile(
                title: const Text('In Progress'),
                leading: Radio<String>(
                  value: TicketStatus.inProgress,
                  groupValue: widget.ticket.status,
                  onChanged: (value) {
                    Navigator.of(context).pop();
                    _updateStatus(value!);
                  },
                ),
              ),
              ListTile(
                title: const Text('Resolved'),
                leading: Radio<String>(
                  value: TicketStatus.resolved,
                  groupValue: widget.ticket.status,
                  onChanged: (value) {
                    Navigator.of(context).pop();
                    _showResolveDialog();
                  },
                ),
              ),
              ListTile(
                title: const Text('Closed'),
                leading: Radio<String>(
                  value: TicketStatus.closed,
                  groupValue: widget.ticket.status,
                  onChanged: (value) {
                    Navigator.of(context).pop();
                    _updateStatus(value!);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showResolveDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Resolve Ticket'),
          content: TextField(
            controller: _resolutionNotesController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Resolution Notes',
              hintText: 'Enter resolution details...',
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
                Navigator.of(context).pop();
                _updateStatus(TicketStatus.resolved);
              },
              child: const Text('Resolve'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.ticketDetails),
        actions: [
          if (widget.currentUser.isAdmin)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: _showStatusUpdateDialog,
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ticket ID
                  Text(
                    widget.ticket.ticketId,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),

                  // Status and Priority
                  Row(
                    children: [
                      StatusBadge(status: widget.ticket.status),
                      const SizedBox(width: 8),
                      PriorityChip(priority: widget.ticket.priority),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Location
                  _buildInfoRow(
                    Icons.location_on,
                    'Location',
                    widget.ticket.location,
                  ),
                  const SizedBox(height: 12),

                  // Category
                  _buildInfoRow(
                    Icons.category,
                    'Category',
                    widget.ticket.category,
                  ),
                  const SizedBox(height: 12),

                  // Reported By
                  _buildInfoRow(
                    Icons.person,
                    'Reported By',
                    widget.ticket.reportedBy,
                  ),
                  const SizedBox(height: 12),

                  // Created At
                  _buildInfoRow(
                    Icons.access_time,
                    'Created At',
                    AppDateUtils.formatDateTime(widget.ticket.createdAt),
                  ),
                  const SizedBox(height: 24),

                  // Description
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.ticket.issueDescription,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 24),

                  // Photos
                  if (widget.ticket.photoUrls.isNotEmpty) ...[
                    const Text(
                      'Photos',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: widget.ticket.photoUrls.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              _showImageDialog(widget.ticket.photoUrls[index]);
                            },
                            child: Container(
                              margin: const EdgeInsets.only(right: 8),
                              width: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: CachedNetworkImage(
                                  imageUrl: widget.ticket.photoUrls[index],
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) =>
                                      const Center(child: CircularProgressIndicator()),
                                  errorWidget: (context, url, error) =>
                                      const Icon(Icons.error),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Resolution details (if resolved)
                  if (widget.ticket.status == TicketStatus.resolved ||
                      widget.ticket.status == TicketStatus.closed) ...[
                    const Divider(),
                    const SizedBox(height: 16),
                    const Text(
                      'Resolution Details',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (widget.ticket.resolvedBy != null)
                      _buildInfoRow(
                        Icons.person_outline,
                        'Resolved By',
                        widget.ticket.resolvedBy!,
                      ),
                    const SizedBox(height: 12),
                    if (widget.ticket.resolvedAt != null)
                      _buildInfoRow(
                        Icons.access_time,
                        'Resolved At',
                        AppDateUtils.formatDateTime(widget.ticket.resolvedAt!),
                      ),
                    const SizedBox(height: 12),
                    if (widget.ticket.resolvedAt != null)
                      _buildInfoRow(
                        Icons.timer,
                        'Time to Resolve',
                        AppDateUtils.calculateTimeToResolve(
                          widget.ticket.createdAt,
                          widget.ticket.resolvedAt!,
                        ),
                      ),
                    const SizedBox(height: 12),
                    if (widget.ticket.resolutionNotes != null) ...[
                      const Text(
                        'Resolution Notes',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.ticket.resolutionNotes!,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ],
                ],
              ),
            ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        Expanded(
          child: Text(value),
        ),
      ],
    );
  }

  void _showImageDialog(String imageUrl) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.contain,
            placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator()),
            errorWidget: (context, url, error) => const Icon(Icons.error),
          ),
        );
      },
    );
  }
}
