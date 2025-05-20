import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:step_up/backend/schema/applications_record.dart';
import 'package:step_up/backend/schema/events_record.dart';

class ApplicationsListPage extends StatefulWidget {
  final EventsRecord event;
  const ApplicationsListPage({super.key, required this.event});

  @override
  State<ApplicationsListPage> createState() => _ApplicationsListPageState();
}

class _ApplicationsListPageState extends State<ApplicationsListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Applications for "${widget.event.title}"'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('applications')
            .where('event_id', isEqualTo: widget.event.reference.id)
            .snapshots(),
        builder: (ctx, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snap.data?.docs ?? [];
          if (docs.isEmpty) {
            return const Center(child: Text('No applications yet.'));
          }
          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final app = ApplicationsRecord.fromSnapshot(docs[i]);
              final isEventStillOpen = widget.event.status == 'open';

              return FutureBuilder<DocumentSnapshot>(
                // lookup the volunteer’s user doc
                future: app.orgUserRef?.get(),
                builder: (ctx, userSnap) {
                  String name = 'Unknown';
                  if (userSnap.connectionState == ConnectionState.done &&
                      userSnap.hasData &&
                      userSnap.data!.data() is Map<String, dynamic>) {
                    final userData =
                        userSnap.data!.data()! as Map<String, dynamic>;
                    name = userData['full_name'] ??
                        userData['displayName'] ??
                        userData['name'] ??
                        'Unknown';
                  }

                  // format the date
                  final dateStr = app.applicationDate != null
                      ? DateFormat.yMMMd().format(app.applicationDate!)
                      : '—';

                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(name.isNotEmpty ? name[0] : '?'),
                    ),
                    title: Text(name),
                    subtitle:
                        Text('Applied on $dateStr\nStatus: ${app.status}'),
                    isThreeLine: true,
                    trailing: app.status == 'pending' && isEventStillOpen
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.check,
                                    color: Colors.green),
                                onPressed: () => _approve(app),
                              ),
                              IconButton(
                                icon:
                                    const Icon(Icons.clear, color: Colors.red),
                                onPressed: () => _reject(app),
                              ),
                            ],
                          )
                        : null,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  void _reject(ApplicationsRecord app) {
    final messenger = ScaffoldMessenger.of(context);
    app.reference.update({'status': 'rejected'}).then((_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Application rejected')),
      );
    }).catchError((e) {
      messenger.showSnackBar(
        SnackBar(content: Text('Error rejecting: $e')),
      );
    });
  }

  Future<void> _approve(ApplicationsRecord app) async {
    final messenger = ScaffoldMessenger.of(context);
    final evtRef = widget.event.reference;

    try {
      await FirebaseFirestore.instance.runTransaction((tx) async {
        // 1) Read event doc first
        final evtSnap = await tx.get(evtRef);
        final data = evtSnap.data() as Map<String, dynamic>? ?? {};
        final currentNeeded = (data['number_of_volunteers_needed'] ?? 0) as int;
        final newNeeded = currentNeeded - 1;

        // 2) Update event (decrement + possibly close)
        final eventUpdates = <String, dynamic>{
          'number_of_volunteers_needed': newNeeded,
        };
        if (newNeeded <= 0) {
          eventUpdates['status'] = 'closed';
        }
        tx.update(evtRef, eventUpdates);

        // 3) Update application status
        tx.update(app.reference, {'status': 'approved'});
      });
      messenger.showSnackBar(
        const SnackBar(content: Text('Application approved')),
      );
    } catch (e, stack) {
      debugPrint('Approve failed: $e\n$stack');
      messenger.showSnackBar(
        SnackBar(content: Text('Error approving: $e')),
      );
    }
  }
}
