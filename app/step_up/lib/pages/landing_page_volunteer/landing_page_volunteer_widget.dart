import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:step_up/auth/firebase_auth/auth_util.dart';
import 'package:step_up/backend/schema/applications_record.dart';
import 'landing_page_volunteer_model.dart';
import 'volunteer_event_card.dart';

// This widget is the entry point for the volunteer landing page.
// Set up the Provider so that the page can use the model for data.
class VolunteerLandingPage extends StatelessWidget {
  const VolunteerLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<LandingPageVolunteerModel>(
      create: (_) => LandingPageVolunteerModel(),
      child: const LandingPageVolunteerContent(),
    );
  }
}

// This widget shows the full page content for the volunteer landing page.
// It includes a search field, a dropdown for filtering events, and a list of events.
class LandingPageVolunteerContent extends StatelessWidget {
  const LandingPageVolunteerContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LandingPageVolunteerModel>(
      builder: (context, model, child) {
        debugPrint(
            "Volunteer UI building with ${model.filteredEvents.length} events");
        return Scaffold(
          backgroundColor: Colors.grey[100],
          appBar: AppBar(
            title: const Text('Search Events'),
            centerTitle: true,
            backgroundColor: Colors.blueAccent,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Always-visible title for search field
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Search Events',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                // The search field
                TextField(
                  key: const ValueKey('search_field'),
                  onChanged: (value) {
                    model.updateSearchKeyword(value);
                  },
                  decoration: InputDecoration(
                    hintText: 'Enter keywords...',
                    hintStyle: const TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderSide:
                          const BorderSide(color: Colors.grey, width: 1.0),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                          color: Colors.blueAccent, width: 2.0),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Always-visible title for dropdown filter
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Filter by Event Type',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                // Dropdown for event type filtering
                DropdownButtonFormField<String>(
                  key: const ValueKey('filter_dropdown'),
                  value: model.selectedEventType,
                  decoration: InputDecoration(
                    hintText: 'Select an event type',
                    hintStyle: const TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderSide:
                          const BorderSide(color: Colors.grey, width: 1.0),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                          color: Colors.blueAccent, width: 2.0),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: const [
                    DropdownMenuItem<String>(
                      value: null,
                      child: Text('All Event Types', style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),),
                    ),
                    DropdownMenuItem<String>(
                      value: 'Healthcare and Elderly Care',
                      child: Text('Healthcare and Elderly Care'),
                    ),
                    DropdownMenuItem<String>(
                      value: 'Education and Youth Support',
                      child: Text('Education and Youth Support'),
                    ),
                    DropdownMenuItem<String>(
                      value: 'Community Services and Welfare',
                      child: Text('Community Services and Welfare'),
                    ),
                    DropdownMenuItem<String>(
                      value: 'Emergency and Public Safety',
                      child: Text('Emergency and Public Safety'),
                    ),
                    DropdownMenuItem<String>(
                      value: 'Environment and Animal Welfare',
                      child: Text('Environment and Animal Welfare'),
                    ),
                    DropdownMenuItem<String>(
                      value: 'Arts, Culture and Religious',
                      child: Text('Arts, Culture and Religious'),
                    ),
                  ],
                  onChanged: (String? newValue) {
                    model.updateSelectedEventType(newValue);
                  },
                  isExpanded: true,
                ),

                const SizedBox(height: 16),
                // Display the filtered events list
                Expanded(
                  child: model.filteredEvents.isEmpty
                      ? const Center(
                          child: Text('No events found.'),
                        )
                      : ListView.builder(
                          itemCount: model.filteredEvents.length,
                          itemBuilder: (context, index) {
                            final event = model.filteredEvents[index];
                            return VolunteerEventCard(
                              event: event,
                              applyWidget: EventApplicationWidget(
                                  key: ValueKey('button_apply_${event.title}'),
                                  currentUserRef: currentUserReference,
                                  eventId: event.reference.id),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// This widget shows an 'Apply' button.
// It checks if the user has already applied to the event.
// If they have, it shows a message saying they already applied.
// If they haven't, it submits the application and shows a success message.
class EventApplicationWidget extends StatefulWidget {
  final DocumentReference<Object?>? currentUserRef;
  final String eventId;

  const EventApplicationWidget({
    super.key,
    required this.currentUserRef,
    required this.eventId,
  });

  @override
  State<EventApplicationWidget> createState() => _EventApplicationWidgetState();
}

class _EventApplicationWidgetState extends State<EventApplicationWidget> {
  final ApplicationsRepository _applicationsRepository =
      ApplicationsRepository();

  Future<void> onApplyButtonPressed() async {
    bool alreadyApplied = await _applicationsRepository.hasUserApplied(
      widget.currentUserRef,
      widget.eventId,
    );

    // Check if this widget is still mounted.
    if (!mounted) return;

    if (alreadyApplied) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('You have already applied for this event.')),
      );
      return;
    }

    try {
      await _applicationsRepository.createApplication(
        currentUserRef: widget.currentUserRef,
        eventId: widget.eventId,
        applicationDate: DateTime.now(),
        status: 'pending',
      );

      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Application submitted successfully.')),
      );
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error submitting application: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onApplyButtonPressed,
      child: const Text('Apply for Event'),
    );
  }
}