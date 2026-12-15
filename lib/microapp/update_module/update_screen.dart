
import 'package:flutter/material.dart';

import '../../models/user_model.dart';
import '../../service/api_service.dart';
import '../../utils/error_handler.dart';

class UpdateScreen extends StatefulWidget {
  final UserModel student;

  const UpdateScreen({
    super.key,
    required this.student,
  });

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  final ApiService apiService = ApiService();

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController courseController;

  bool loading = false;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.student.name,
    );

    emailController = TextEditingController(
      text: widget.student.email,
    );

    courseController = TextEditingController(
      text: widget.student.course,
    );
  }

  Future<void> updateStudent() async {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        courseController.text.trim().isEmpty) {
      ErrorHandler.showError(
        context,
        Exception('All fields are required'),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      final updatedStudent = UserModel(
        id: widget.student.id,
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        course: courseController.text.trim(),
      );

      await apiService.updateUser(updatedStudent);

      if (!mounted) return;

      ErrorHandler.showSuccess(
        context,
        'Student updated successfully!',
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
    nameController.dispose();
    emailController.dispose();
    courseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Update Student'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Student Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: courseController,
              decoration: const InputDecoration(
                labelText: 'Course',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: loading ? null : updateStudent,
                child: loading
                    ? const CircularProgressIndicator()
                    : const Text('UPDATE STUDENT'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
