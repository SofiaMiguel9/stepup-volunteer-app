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
  Future<void> _pickDate(bool isStartDate, EditEventModel model) async {
    final initialDate = isStartDate
        ? (model.startDate ?? DateTime.now())
        : (model.endDate ?? (model.startDate ?? DateTime.now()));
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
                  controller: model.titleController,
                  decoration: const InputDecoration(labelText: 'Title *'),
                ),
                const SizedBox(height: 16),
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
                TextFormField(
                  controller: model.locationController,
                  decoration: const InputDecoration(labelText: 'Location *'),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: model.volunteersController,
                  decoration:
                      const InputDecoration(labelText: 'Volunteers Needed'),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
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
                TextFormField(
                  controller: model.descriptionController,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Description *'),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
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
