import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:step_up/backend/schema/events_record.dart';
import 'package:step_up/pages/landing_page_organization/edit_event/edit_event_model.dart';
import 'package:step_up/pages/landing_page_organization/edit_event/edit_event_widget.dart';
import 'package:step_up/pages/landing_page_organization/new_event/new_event_model.dart';
import 'package:step_up/pages/landing_page_organization/new_event/new_event_widget.dart';
import 'landing_page_organization_model.dart';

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

class OrganizationLandingPageContent extends StatelessWidget {
  const OrganizationLandingPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<OrgEventsModel>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Events'),
        centerTitle: true,
      ),
      body: model.events.isEmpty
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
      floatingActionButton: FloatingActionButton(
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
    );
  }
}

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
    final Map<String, String> eventTypeImages = {
      'Healthcare and Elderly Care':
          'https://img.freepik.com/premium-photo/interracial-elderly-couple-happily-strolling-park-generated-by-ai_251317-1960.jpg?w=996',
      'Education and Youth Support':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSH2w8FZMGdOSTFJF_-t_1ijUQzPjg2X1XmBrGguXahH_APv2S9I1rMW_TxcpvpF1ITfRU&usqp=CAU',
      'Community Services and Welfare':
          'https://alachuachronicle.com/wp-content/uploads/2025/01/Child-Welfare-Foster-Care-2.jpg',
      'Emergency and Public Safety':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5THQzd6oDgd8VE4Ll5JLHfQAmUznXGLLVNA&s',
      'Environment and Animal Welfare':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTAH_RT12F6C6LHrkJivra9BF_CoDcQWE3JZQ&s',
      'Arts, Culture and Religious':
          'https://miro.medium.com/v2/resize:fit:960/1*8NSCzeT91w52QfFSpMYaVw.jpeg',
    };

    final String imageUrl = eventTypeImages[event.eventType] ??
        'https://dummyimage.com/400x200/cccccc/000000.png&text=No+Image';
    final now = DateTime.now();
    // Determine event status ("OPEN" if the event end date is in the future).
    final isOpen = event.endDate == null || event.endDate!.isAfter(now);
    final statusLabel = isOpen ? 'OPEN' : 'CLOSED';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 400,
              height: 200,
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(child: Icon(Icons.error));
                },
              ),
            ),
            // Event details.
            Padding(
              padding: const EdgeInsets.all(16.0),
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
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isOpen ? Colors.green[100] : Colors.red[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          statusLabel,
                          style: TextStyle(
                            color: isOpen ? Colors.green[800] : Colors.red[800],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: onEditPressed,
                      child: const Text('Edit Event'),
                    ),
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
