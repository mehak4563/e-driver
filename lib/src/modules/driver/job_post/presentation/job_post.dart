import 'package:edriver_updated/src/components/bottom_rounded_header.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/components/value_box.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'widget/searchable_down.dart';

class DriverPostJobScreen extends StatefulWidget {
  const DriverPostJobScreen({super.key});

  @override
  State<DriverPostJobScreen> createState() => _DriverPostJobScreenState();
}

class _DriverPostJobScreenState extends State<DriverPostJobScreen> {
  final _formKey = GlobalKey<FormState>();
  final _introController = TextEditingController();
  final _jobTypeController = TextEditingController();
  final _experienceController = TextEditingController();
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;
  String? _selectedJobType;
  int? _experienceYears;

  final List<String> _jobTypes = [
    'Full-time',
    'Half-day',
    'Hourly',
    'Night Shift',
    'Weekend Only'
  ];

  Future<void> _pickTime({required bool isStart}) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      if (_selectedJobType == 'Night Shift') {
        final int pickedMinutes = picked.hour * 60 + picked.minute;
        const int nightStart = 20 * 60; // 8 PM
        const int nightEnd = 6 * 60; // 6 AM

        if (!(pickedMinutes >= nightStart || pickedMinutes <= nightEnd)) {
          _showError(
              'Time must be between 8:00 PM and 6:00 AM for Night Shift');
          return;
        }
      }

      setState(() {
        if (isStart) {
          _startTime = picked;
        } else {
          _endTime = picked;
        }
      });
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: AppColors.appColor2,
      content: Text(msg),
      behavior: SnackBarBehavior.floating,
    ));
  }

  bool _isTimeDurationValid() {
    if (_startTime != null && _endTime != null) {
      final startMinutes = _startTime!.hour * 60 + _startTime!.minute;
      final endMinutes = _endTime!.hour * 60 + _endTime!.minute;
      final duration = (endMinutes - startMinutes).abs();

      if (_selectedJobType == 'Hourly' && duration > 60) {
        _showError("Hourly jobs must be max 1 hour long.");
        return false;
      }
    }
    return true;
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;

    // Time checks
    if (_selectedJobType != 'Full-time') {
      if (_startTime == null || _endTime == null) {
        _showError("Please select both start and end time.");
        return;
      }
      if (!_isTimeDurationValid()) return;
    }

    if (_selectedJobType == null || _experienceYears == null) {
      _showError("Please fill all required fields.");
      return;
    }

    final driverData = {
      'Available Time': _selectedJobType == 'Full-time'
          ? 'Full-day'
          : '${_startTime!.format(context)} - ${_endTime!.format(context)}',
      'Job Type': _selectedJobType,
      'Intro': _introController.text.trim(),
      'Experience': '$_experienceYears years',
    };

    if (kDebugMode) {
      print(driverData);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Job posted successfully!'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.appColor2,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final showTimeFields =
        _selectedJobType != null && _selectedJobType != 'Full-time';

    return Scaffold(
      body: Column(
        children: [
          const ScreenHeader(
            value: 'Job Posting',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      EditableDropdown(
                        items: _jobTypes,
                        hintText: "Select Job Type",
                        entryHint: "Enter Job Type",
                        value: _selectedJobType,
                        controller: _jobTypeController,
                        onChanged: (value) {
                          setState(() {
                            _selectedJobType = value;
                            _startTime = null;
                            _endTime = null;
                          });
                        },
                        validator: (value) =>
                            value == null || value.toString().isEmpty
                                ? 'Select a job type'
                                : null,
                      ),
                      if (showTimeFields) ...[
                        const SizedBox(height: 20),
                        const Text("Available Time",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: ValueBox(
                                icon: Icons.access_time,
                                value: _startTime?.format(context),
                                hintText: "Start Time",
                                isTimeBox: true,
                                onTap: () => _pickTime(isStart: true),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ValueBox(
                                icon: Icons.access_time_filled,
                                value: _endTime?.format(context),
                                hintText: "End Time",
                                isTimeBox: true,
                                onTap: () => _pickTime(isStart: false),
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 20),
                      EditableDropdown(
                        items:
                            List.generate(51, (index) => "${index + 1} years"),
                        hintText: "Select Experience",
                        entryHint: "Enter Years of Experience",
                        value: _experienceYears?.toString(),
                        controller: _experienceController,
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              _experienceYears =
                                  int.tryParse(value.split(' ')[0]);
                            });
                          }
                        },
                        validator: (value) =>
                            value == null || value.toString().isEmpty
                                ? 'Select experience'
                                : null,
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _introController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: "Short Introduction",
                          hintText: "Tell something about yourself...",
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) => value == null || value.isEmpty
                            ? 'Intro is required'
                            : null,
                      ),
                      const SizedBox(height: 30),
                      PrimaryButton(
                        onTap: () {
                          _submitForm();
                        },
                        text: 'SAVE',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
