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
  Future<void> _pickDate(bool isStartDate, NewEventModel model) async {
    final initialDate = isStartDate
        ? (model.startDate ?? DateTime.now().add(const Duration(days: 1)))
        : (model.endDate ??
            (model.startDate ?? DateTime.now().add(const Duration(days: 1))));
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate:
          isStartDate ? DateTime.now() : (model.startDate ?? DateTime.now()),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        if (isStartDate) {
          model.startDate = picked;
        } else {
          model.endDate = picked;
        }
      });
    }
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
            child: Column(
              children: [
                // Title field.
                TextFormField(
                  controller: model.titleController,
                  decoration: const InputDecoration(labelText: 'Title *'),
                ),
                const SizedBox(height: 16),
                // Event Type dropdown.
                DropdownButtonFormField<String>(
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
                    if (val != null) {
                      setState(() {
                        model.eventType = val;
                      });
                    }
                  },
                ),
                const SizedBox(height: 16),
                // Location field.
                TextFormField(
                  controller: model.locationController,
                  decoration: const InputDecoration(labelText: 'Location *'),
                ),
                const SizedBox(height: 16),
                // Volunteers Needed field.
                TextFormField(
                  controller: model.volunteersController,
                  decoration:
                      const InputDecoration(labelText: 'Volunteers Needed'),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                // Start Date picker.
                InkWell(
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
                // End Date picker.
                InkWell(
                  onTap: () => _pickDate(false, model),
                  child: InputDecorator(
                    decoration: const InputDecoration(labelText: 'End Date'),
                    child: Text(
                      model.endDate == null
                          ? 'Tap to select a date'
                          : dateTimeFormat('MMM d, yyyy', model.endDate),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Description field.
                TextFormField(
                  controller: model.descriptionController,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Description *'),
                ),
                const SizedBox(height: 16),
                // Save button.
                ElevatedButton(
                  onPressed: () async {
                    await model.saveEvent(context);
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
