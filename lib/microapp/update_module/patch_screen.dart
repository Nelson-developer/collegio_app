
import 'package:flutter/material.dart';

import '../../models/user_model.dart';
import '../../service/api_service.dart';
import '../../utils/error_handler.dart';

class PatchScreen extends StatefulWidget {
  final UserModel student;

  const PatchScreen({
    super.key,
    required this.student,
  });

  @override
  State<PatchScreen> createState() => _PatchScreenState();
}

class _PatchScreenState extends State<PatchScreen> {
  final ApiService apiService = ApiService();

  final TextEditingController valueController =
      TextEditingController();

  String selectedField = 'name';
  bool loading = false;

  Future<void> patchStudent() async {
    final value = valueController.text.trim();

    if (value.isEmpty) {
      ErrorHandler.showError(
        context,
        Exception('Enter a new value'),
      );
      return;
    }

    if (widget.student.id == null) {
      ErrorHandler.showError(
        context,
        Exception('Student ID is missing'),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      await apiService.patchUser(
        widget.student.id!,
        {selectedField: value},
      );

      if (!mounted) return;

      ErrorHandler.showSuccess(
        context,
        'Student information updated successfully!',
      );

      Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;

      ErrorHandler.showError(context, error);
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    valueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Patch Student'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const Icon(
              Icons.edit_note,
              size: 80,
              color: Colors.indigo,
            ),

            const SizedBox(height: 25),

            DropdownButtonFormField<String>(
              value: selectedField,
              decoration: const InputDecoration(
                labelText: 'Select field',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'name',
                  child: Text('Student Name'),
                ),
                DropdownMenuItem(
                  value: 'email',
                  child: Text('Email Address'),
                ),
                DropdownMenuItem(
                  value: 'course',
                  child: Text('Course'),
                ),
              ],
              onChanged: loading
                  ? null
                  : (value) {
                      if (value != null) {
                        setState(() {
                          selectedField = value;
                        });
                      }
                    },
            ),

            const SizedBox(height: 20),

            TextField(
              controller: valueController,
              decoration: const InputDecoration(
                labelText: 'Enter new value',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: loading ? null : patchStudent,
                child: loading
                    ? const CircularProgressIndicator()
                    : const Text('UPDATE FIELD'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
