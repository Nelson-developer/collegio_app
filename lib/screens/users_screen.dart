
import 'package:flutter/material.dart';

import '../service/api_service.dart';
import '../models/user_model.dart';
import '../utils/error_handler.dart';
import '../microapp/update_module/update_screen.dart';
import '../microapp/update_module/patch_screen.dart';
import '../microapp/user_module/add_user_screen.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  final ApiService apiService = ApiService();

  late Future<List<UserModel>> users;

  @override
  void initState() {
    super.initState();
    users = apiService.getUsers();
  }

  // REFRESH STUDENTS
  void refreshStudents() {
    setState(() {
      users = apiService.getUsers();
    });
  }

  // DELETE STUDENT
  Future<void> deleteStudent(UserModel student) async {
    if (student.id == null) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Student'),
        content: Text(
          'Are you sure you want to delete ${student.name}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('DELETE'),
          ),
        ],
      ),
    );

    if (!mounted || confirm != true) return;

    try {
      await apiService.deleteUser(student.id!);

      if (!mounted) return;

      ErrorHandler.showSuccess(
        context,
        'Student deleted successfully!',
      );

      refreshStudents();
    } catch (error) {
      if (!mounted) return;

      ErrorHandler.showError(context, error);
    }
  }

  // OPEN ADD STUDENT SCREEN
  Future<void> openAddStudent() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddUserScreen(),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      refreshStudents();
    }
  }

  // OPEN PUT UPDATE SCREEN
  Future<void> openUpdateScreen(UserModel student) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => UpdateScreen(student: student),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      refreshStudents();
    }
  }

  // OPEN PATCH SCREEN
  Future<void> openPatchScreen(UserModel student) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => PatchScreen(student: student),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      refreshStudents();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Students'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add),
            tooltip: 'Add Student',
            onPressed: openAddStudent,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: refreshStudents,
          ),
        ],
      ),

      body: FutureBuilder<List<UserModel>>(
        future: users,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error,
                    color: Colors.red,
                    size: 60,
                  ),
                  const SizedBox(height: 15),
                  const Text('Failed to load students'),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: refreshStudents,
                    child: const Text('TRY AGAIN'),
                  ),
                ],
              ),
            );
          }

          final studentList = snapshot.data ?? [];

          if (studentList.isEmpty) {
            return const Center(
              child: Text(
                'No students registered yet.',
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              final newUsers = apiService.getUsers();

              setState(() {
                users = newUsers;
              });

              await newUsers;
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: studentList.length,
              itemBuilder: (context, index) {
                final student = studentList[index];

                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),

                    leading: CircleAvatar(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      child: Text(
                        student.name.isNotEmpty
                            ? student.name[0].toUpperCase()
                            : '?',
                      ),
                    ),

                    title: Text(
                      student.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 5),
                        Text('Email: ${student.email}'),
                        Text('Course: ${student.course}'),
                        Text('ID: ${student.id ?? 'N/A'}'),
                      ],
                    ),

                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'put') {
                          openUpdateScreen(student);
                        } else if (value == 'patch') {
                          openPatchScreen(student);
                        } else if (value == 'delete') {
                          deleteStudent(student);
                        }
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'put',
                          child: Row(
                            children: [
                              Icon(Icons.edit, color: Colors.blue),
                              SizedBox(width: 10),
                              Text('Edit Student (PUT)'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'patch',
                          child: Row(
                            children: [
                              Icon(
                                Icons.edit_note,
                                color: Colors.orange,
                              ),
                              SizedBox(width: 10),
                              Text('Edit One Field (PATCH)'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(Icons.delete, color: Colors.red),
                              SizedBox(width: 10),
                              Text('Delete Student'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
