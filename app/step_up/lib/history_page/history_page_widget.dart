import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'history_page_model.dart'; 
import 'history_card.dart';
import 'package:step_up/index.dart';
import '/flutter_flow/flutter_flow_util.dart';

import '/flutter_flow/flutter_flow_theme.dart';

class HistoryPageWidget extends StatefulWidget {
  const HistoryPageWidget({super.key});

  static String routeName = 'HistoryPage';
  static String routePath = '/historyPage';

  @override
  State<HistoryPageWidget> createState() => _HistoryPageWidgetState();
}

class _HistoryPageWidgetState extends State<HistoryPageWidget> {
  late HistoryPageModel _model;

  @override
  void initState() {
    super.initState();
    _model = HistoryPageModel();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _model,
      child: Scaffold(
        appBar: AppBar(
        title: const Text('My History'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        automaticallyImplyLeading: false,
      ),

        body: Consumer<HistoryPageModel>(
          builder: (context, model, _) {
            return RefreshIndicator(
              onRefresh: model.loadUserHistory,
              child: model.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : model.applications
                          .where((app) => app.status == 'approved')
                          .isEmpty
                      ? const Center(child: Text('No approved applications found.'))
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: model.applications
                              .where((app) => app.status == 'approved')
                              .length,
                          itemBuilder: (context, index) {
                            final approvedApps = model.applications
                                .where((app) => app.status == 'approved')
                                .toList();
                            final application = approvedApps[index];
                            final event = model.eventsMap[application.eventId];
                            if (event == null) return const SizedBox();
                            return HistoryCard(
                              event: event,
                              application: application,
                            );
                          },
                        ),
            );
          },
        ),
      ),
    );
  }
}