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
            automaticallyImplyLeading: false,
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
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Enter keywords...',
                    hintStyle: const TextStyle(
                        color: Colors.grey, fontStyle: FontStyle.italic),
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
                  iconEnabledColor: Colors.grey,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Select an event type',
                    hintStyle: const TextStyle(
                        color: Colors.grey, fontStyle: FontStyle.italic),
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
                      child: Text(
                        'All Event Types',
                        style: TextStyle(
                            color: Colors.grey, fontStyle: FontStyle.italic),
                      ),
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
  bool _isApplying = false;

  late final Stream<QuerySnapshot> _applicationStream;

  @override
  void initState() {
    super.initState();
    // Firestore query for “this user + this event”
    _applicationStream = FirebaseFirestore.instance
        .collection('applications')
        .where('user_id', isEqualTo: widget.currentUserRef)
        .where('event_id', isEqualTo: widget.eventId)
        .limit(1)
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: _applicationStream,
      builder: (context, snap) {
        // 1) Still loading?
        if (snap.connectionState == ConnectionState.waiting) {
          return const ElevatedButton(
            onPressed: null,
            child: SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        }

        final docs = snap.data?.docs ?? [];
        // 2) No application yet → show “Apply” button
        if (docs.isEmpty) {
          return ElevatedButton(
            onPressed: _isApplying ? null : _onApplyPressed,
            child: _isApplying
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Apply for Event'),
          );
        }

        // 3) We have an application → show its live status
        final appRecord = ApplicationsRecord.fromSnapshot(docs.first);
        final status = appRecord.status;
        late Color col;
        switch (status) {
          case 'approved':
            col = Colors.green;
            break;
          case 'rejected':
            col = Colors.red;
            break;
          default:
            col = Colors.orange;
        }
        return Chip(
          label: Text(status.toUpperCase()),
          backgroundColor: col.withOpacity(0.2),
          labelStyle: TextStyle(color: col, fontWeight: FontWeight.bold),
        );
      },
    );
  }

  Future<void> _onApplyPressed() async {
    // Capture these before any awaits
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    setState(() => _isApplying = true);
    try {
      // Double-check no existing application slipped in
      final already = await _applicationsRepository.hasUserApplied(
        widget.currentUserRef,
        widget.eventId,
      );

      if (already) {
        navigator.pop();
        messenger.showSnackBar(
          const SnackBar(
              content: Text('You have already applied for this event.')),
        );
      } else {
        await _applicationsRepository.createApplication(
          currentUserRef: widget.currentUserRef,
          eventId: widget.eventId,
          applicationDate: DateTime.now(),
          status: 'pending',
        );
        navigator.pop();
        messenger.showSnackBar(
          const SnackBar(content: Text('Application submitted successfully.')),
        );
      }
    } catch (e) {
      // On error, still pop and show the error message
      navigator.pop();
      messenger.showSnackBar(
        SnackBar(content: Text('Error submitting application: $e')),
      );
    } finally {
      if (mounted) setState(() => _isApplying = false);
    }
  }
}