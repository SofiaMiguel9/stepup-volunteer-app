import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:step_up/backend/schema/events_record.dart';
import 'package:step_up/pages/landing_page_organization/applications_list.dart';
import 'package:step_up/pages/landing_page_organization/edit_event/edit_event_model.dart';
import 'package:step_up/pages/landing_page_organization/edit_event/edit_event_widget.dart';
import 'package:step_up/pages/landing_page_organization/landing_page_organization_model.dart';
import 'package:step_up/pages/landing_page_organization/new_event/new_event_model.dart';
import 'package:step_up/pages/landing_page_organization/new_event/new_event_widget.dart';

// This widget creates an instance of OrgEventsModel and provides it to the child widget.
class OrganizationLandingPage extends StatelessWidget {
  const OrganizationLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<OrgEventsModel>(
      create: (_) => OrgEventsModel(),
      child: const OrganizationLandingPageContent(),
    );
  }
}

// This widget shows the full landing page content for the organization.
// It includes an AppBar, a list of events, and a floating action button to create a new event.
class OrganizationLandingPageContent extends StatelessWidget {
  const OrganizationLandingPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<OrgEventsModel>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Events'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        automaticallyImplyLeading: false,
      ),

      // Allow body & FAB to extend under the navbar
      extendBody: true,

      // Position FAB at bottom-right floating above navbar
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        // Lift FAB up by the height of the navbar (approx. 70px)
        padding: const EdgeInsets.only(bottom: 70),
        child: FloatingActionButton(
          key: const ValueKey('fab_new_event'),
          onPressed: () async {
            // Navigate to NewEventPage to create a new event.
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ChangeNotifierProvider<NewEventModel>(
                  create: (_) => NewEventModel(),
                  child: const NewEventPageContent(),
                ),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),

      // Push the list content up so its last item isn't hidden by the navbar
      body: Padding(
        padding: const EdgeInsets.only(bottom: 70),
        child: model.events.isEmpty
            ? const Center(child: Text('No events found.'))
            : ListView.builder(
                itemCount: model.events.length,
                itemBuilder: (context, index) {
                  final event = model.events[index];
                  return EventCard(
                    event: event,
                    onEditPressed: () async {
                      // Navigate to the EditEventPage, passing the event record.
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChangeNotifierProvider<EditEventModel>(
                            create: (_) => EditEventModel(eventRecord: event),
                            child: const EditEventPageContent(),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}

// This widget shows a card for each event.
// It includes a thumbnail image, title, type, location, dates, and a description.
// The card also includes an Edit button that opens the EditEventPage when pressed.
class EventCard extends StatelessWidget {
  final EventsRecord event;
  final VoidCallback onEditPressed;

  const EventCard({
    super.key,
    required this.event,
    required this.onEditPressed,
  });

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat.yMMMd();
    final start =
        event.startDate != null ? fmt.format(event.startDate!) : 'TBD';
    final end = event.endDate != null ? fmt.format(event.endDate!) : '—';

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
    final assetPath = assetMap[event.eventType]!;

    final now = DateTime.now();
    final isOpen = event.endDate == null || event.endDate!.isAfter(now);
    final bgCol =
        isOpen ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2);
    final fgCol = isOpen ? Colors.green[800]! : Colors.red[800]!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 2,
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Stack(
            children: [
              // 1) Background image
              Image.asset(assetPath, fit: BoxFit.cover, width: double.infinity),

              // 2) Semi-transparent overlay at bottom
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  color: Colors.black.withOpacity(0.5),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Row 1: Title
                      Text(
                        event.title,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),

                      // Row 2: Event type
                      Text(
                        event.eventType,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: Colors.white70),
                      ),
                      const SizedBox(height: 8),

                      // Row 3: Location
                      Row(
                        children: [
                          const Icon(Icons.location_on,
                              size: 16, color: Colors.white70),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              event.location,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: Colors.white70),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),

                      // Row 4: Volunteers + Status
                      Row(
                        children: [
                          const Icon(Icons.group,
                              size: 16, color: Colors.white70),
                          const SizedBox(width: 4),
                          Text(
                            '${event.volunteersNeeded} needed',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: Colors.white70),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: bgCol,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              isOpen ? 'OPEN' : 'CLOSED',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                      color: fgCol,
                                      fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),

                      // Row 5: Dates + Edit & Applications buttons
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Row(
                          children: [
                            const Icon(Icons.date_range,
                                size: 16, color: Colors.white70),
                            const SizedBox(width: 4),
                            Text(
                              '$start – $end',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: Colors.white70),
                            ),
                            const Spacer(),
                            ElevatedButton(
                              key: ValueKey('button_edit_${event.title}'),
                              onPressed: onEditPressed,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white70,
                                foregroundColor: Colors.black87,
                                minimumSize: const Size(48, 32),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                              ),
                              child: const Text('Edit'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ApplicationsListPage(event: event),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white70,
                                foregroundColor: Colors.black87,
                                minimumSize: const Size(48, 32),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                              ),
                              child: const Text('View Applications'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
