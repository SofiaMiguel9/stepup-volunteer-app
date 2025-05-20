import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '/backend/schema/events_record.dart';
import '/backend/schema/applications_record.dart';

class HistoryCard extends StatelessWidget {
  final EventsRecord event;
  final ApplicationsRecord application;

  const HistoryCard({
    super.key,
    required this.event,
    required this.application,
  });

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

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagem no topo do card
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                assetPath,
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, size: 150),
              ),
            ),
            const SizedBox(height: 12),

            // Title
            Text(
              event.title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            // Event Type
            Text(
              event.eventType,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontStyle: FontStyle.italic,
                    color: Colors.grey[600],
                  ),
            ),
            const SizedBox(height: 8),
            // Dates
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
            const SizedBox(height: 8),
            // Location
            Row(
              children: [
                const Icon(Icons.location_on, size: 16),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    event.location,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            //
          ],
        ),
      ),
    );
  }
}