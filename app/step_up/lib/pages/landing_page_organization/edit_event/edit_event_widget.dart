import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'edit_event_model.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EditEventPageContent extends StatefulWidget {
  const EditEventPageContent({super.key});

  @override
  State<EditEventPageContent> createState() => _EditEventPageContentState();
}

class _EditEventPageContentState extends State<EditEventPageContent> {
  @override
  Widget build(BuildContext context) {
    final model = Provider.of<EditEventModel>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Event'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            child: Column(
              children: [
                TextFormField(
                  key: const ValueKey('field_title'),
                  controller: model.titleController,
                  decoration: const InputDecoration(labelText: 'Title *'),
                  readOnly: true,
                ),
                const SizedBox(height: 16),
                InputDecorator(
                  key: const ValueKey('field_event_type'),
                  decoration: const InputDecoration(labelText: 'Event Type'),
                  child: Text(model.eventType),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  key: const ValueKey('field_location'),
                  controller: model.locationController,
                  decoration: const InputDecoration(labelText: 'Location *'),
                  readOnly: true,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  key: const ValueKey('field_volunteers'),
                  controller: model.volunteersController,
                  decoration:
                      const InputDecoration(labelText: 'Volunteers Needed'),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                InputDecorator(
                  key: const ValueKey('field_start_date'),
                  decoration: const InputDecoration(labelText: 'Start Date'),
                  child: Text(
                    dateTimeFormat(
                      'MMM d, yyyy',
                      model.startDate!,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                InputDecorator(
                  key: const ValueKey('field_end_date'),
                  decoration: const InputDecoration(labelText: 'End Date'),
                  child: Text(
                    model.endDate != null
                        ? dateTimeFormat(
                            'MMM d, yyyy',
                            model.endDate!,
                          )
                        : '',
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  key: const ValueKey('field_description'),
                  controller: model.descriptionController,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Description '),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  key: const ValueKey('button_save'),
                  onPressed: () async {
                    await model.updateEvent();
                    if (!mounted) return;
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (Navigator.canPop(context)) {
                        Navigator.pop(context);
                      }
                    });
                  },
                  child: const Text('Save'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
