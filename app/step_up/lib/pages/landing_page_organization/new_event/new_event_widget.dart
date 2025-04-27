import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'new_event_model.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NewEventPageContent extends StatefulWidget {
  const NewEventPageContent({super.key});

  @override
  State<NewEventPageContent> createState() => _NewEventPageContentState();
}

class _NewEventPageContentState extends State<NewEventPageContent> {
  final _formKey = GlobalKey<FormState>();

  Future<void> _pickDate(bool isStartDate, NewEventModel model) async {
    final initial = isStartDate
        ? (model.startDate ?? DateTime.now().add(const Duration(days: 1)))
        : (model.endDate ??
            (model.startDate ?? DateTime.now().add(const Duration(days: 1))));
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: isStartDate
          ? DateTime.now()
          : (model.startDate ?? DateTime.now().add(const Duration(days: 1))),
      lastDate: DateTime(2100),
    );

    if (!mounted) return;

    if (picked == null) return;

    // Enforce end ≥ start
    if (!isStartDate &&
        model.startDate != null &&
        picked.isBefore(model.startDate!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('End date must be on or after start date')),
      );
      return;
    }

    setState(() {
      if (isStartDate) {
        model.startDate = picked;
        // If existing endDate is now before the new start, clear it
        if (model.endDate != null && model.endDate!.isBefore(picked)) {
          model.endDate = null;
        }
      } else {
        model.endDate = picked;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<NewEventModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('New Event'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Title *
                TextFormField(
                  key: const ValueKey('field_title'),
                  controller: model.titleController,
                  decoration: const InputDecoration(labelText: 'Title *'),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? 'Title is required'
                      : null,
                ),
                const SizedBox(height: 16),

                // Event Type *
                DropdownButtonFormField<String>(
                  key: const ValueKey('field_event_type'),
                  value: model.eventType,
                  decoration: const InputDecoration(labelText: 'Event Type *'),
                  items: const [
                    DropdownMenuItem(
                      value: 'Healthcare and Elderly Care',
                      child: Text('Healthcare and Elderly Care'),
                    ),
                    DropdownMenuItem(
                      value: 'Education and Youth Support',
                      child: Text('Education and Youth Support'),
                    ),
                    DropdownMenuItem(
                      value: 'Community Services and Welfare',
                      child: Text('Community Services and Welfare'),
                    ),
                    DropdownMenuItem(
                      value: 'Emergency and Public Safety',
                      child: Text('Emergency and Public Safety'),
                    ),
                    DropdownMenuItem(
                      value: 'Environment and Animal Welfare',
                      child: Text('Environment and Animal Welfare'),
                    ),
                    DropdownMenuItem(
                      value: 'Arts, Culture and Religious',
                      child: Text('Arts, Culture and Religious'),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) setState(() => model.eventType = val);
                  },
                  validator: (v) => v == null || v.isEmpty
                      ? 'Please select an event type'
                      : null,
                ),
                const SizedBox(height: 16),

                // Location *
                TextFormField(
                  key: const ValueKey('field_location'),
                  controller: model.locationController,
                  decoration: const InputDecoration(labelText: 'Location *'),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? 'Location is required'
                      : null,
                ),
                const SizedBox(height: 16),

                // Volunteers Needed *
                TextFormField(
                  key: const ValueKey('field_volunteers'),
                  controller: model.volunteersController,
                  decoration:
                      const InputDecoration(labelText: 'Volunteers Needed *'),
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Please enter volunteers needed';
                    }
                    final n = int.tryParse(v);
                    if (n == null || n < 1) {
                      return 'Enter a valid positive number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Start Date *
                InkWell(
                  key: const ValueKey('field_start_date'),
                  onTap: () => _pickDate(true, model),
                  child: InputDecorator(
                    decoration:
                        const InputDecoration(labelText: 'Start Date *'),
                    child: Text(
                      model.startDate == null
                          ? 'Tap to select a date'
                          : dateTimeFormat('MMM d, yyyy', model.startDate),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // End Date *
                InkWell(
                  key: const ValueKey('field_end_date'),
                  onTap: () => _pickDate(false, model),
                  child: InputDecorator(
                    decoration: const InputDecoration(labelText: 'End Date *'),
                    child: Text(
                      model.endDate == null
                          ? 'Tap to select a date'
                          : dateTimeFormat('MMM d, yyyy', model.endDate),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Description *
                TextFormField(
                  key: const ValueKey('field_description'),
                  controller: model.descriptionController,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Description *'),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? 'Description is required'
                      : null,
                ),
                const SizedBox(height: 24),

                // Save button
                ElevatedButton(
                  key: const ValueKey('button_save'),
                  onPressed: () async {
                    // Run all field validators
                    if (!_formKey.currentState!.validate()) return;

                    // Ensure end date is selected
                    if (model.endDate == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('End date is required')),
                      );
                      return;
                    }

                    // Final check: end ≥ start
                    if (model.endDate!.isBefore(model.startDate!)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content:
                              Text('End date must be on or after start date'),
                        ),
                      );
                      return;
                    }

                    // All good: save and pop
                    await model.saveEvent(context);
                    if (!mounted) return;
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (Navigator.canPop(context)) Navigator.pop(context);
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