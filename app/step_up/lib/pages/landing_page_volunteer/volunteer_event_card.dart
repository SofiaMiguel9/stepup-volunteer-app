import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:step_up/backend/schema/events_record.dart';

// This widget shows a card for each event.
// It includes a thumbnail image, title, type, location, dates, and a description.
class VolunteerEventCard extends StatelessWidget {
  final EventsRecord event;
  final Widget applyWidget;

  const VolunteerEventCard({
    super.key,
    required this.event,
    required this.applyWidget,
  });

  // Open the bottom sheet to show event details.
  void _showDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // drag handle
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Title
              Text(
                event.title,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              // Event type (italic, small)
              Text(
                event.eventType,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 8),
              // **Organization name**
              FutureBuilder<DocumentSnapshot>(
                future: event.orgUserRef?.get(),
                builder: (ctx, orgSnap) {
                  String orgName = 'Unknown organization';
                  if (orgSnap.connectionState == ConnectionState.waiting) {
                    orgName = 'Loading organization…';
                  } else if (orgSnap.hasError) {
                    orgName = 'Organization info unavailable';
                  } else if (orgSnap.hasData &&
                      orgSnap.data!.data() is Map<String, dynamic>) {
                    final data = orgSnap.data!.data()! as Map<String, dynamic>;
                    orgName = data['full_name'] ??
                        data['displayName'] ??
                        data['name'] ??
                        'Unknown organization';
                  }
                  return Row(
                    children: [
                      const Icon(Icons.business, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        orgName,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  );
                },
              ),
              const Divider(height: 24),
              // Location row
              Row(
                children: [
                  const Icon(Icons.location_on, size: 20),
                  const SizedBox(width: 4),
                  Expanded(child: Text(event.location)),
                ],
              ),
              const SizedBox(height: 8),
              // Dates row
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    event.startDate != null
                        ? DateFormat.yMMMd().format(event.startDate!)
                        : '—',
                  ),
                  const Text('  to  '),
                  Text(
                    event.endDate != null
                        ? DateFormat.yMMMd().format(event.endDate!)
                        : '—',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Volunteers needed row
              Row(
                children: [
                  const Icon(Icons.group, size: 20),
                  const SizedBox(width: 4),
                  Text('${event.volunteersNeeded} volunteers needed'),
                ],
              ),
              const Divider(height: 24),
              // Description
              Text(
                'Description',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                event.description,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              // Apply button
              Center(child: applyWidget),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final assetMap = <String, String>{
      'Healthcare and Elderly Care':
          'assets/images/healthcare_elderly_care_mdpi.webp',
      'Education and Youth Support':
          'assets/images/education_youth_support_mdpi.webp',
      'Community Services and Welfare':
          'assets/images/community_services_mdpi.webp',
      'Emergency and Public Safety': 'assets/images/public_safety_mdpi.webp',
      'Environment and Animal Welfare':
          'assets/images/animal_welfare_mdpi.webp',
      'Arts, Culture and Religious': 'assets/images/arts_culture_mdpi.webp',
    };

    final assetPath = assetMap[event.eventType] ?? 'assets/images/default.webp';

    return GestureDetector(
      onTap: () => _showDetails(context),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Thumbnail image
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(
                assetPath,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 200,
                    child: Center(child: Icon(Icons.error)),
                  );
                },
              ),
            ),
            // Summary: title, type, location, and now dates
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    event.eventType,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    event.location,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 8),
                  // <-- New dates line in the card
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        event.startDate != null
                            ? DateFormat.yMMMd().format(event.startDate!)
                            : '—',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const Text(' – '),
                      Text(
                        event.endDate != null
                            ? DateFormat.yMMMd().format(event.endDate!)
                            : '—',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}