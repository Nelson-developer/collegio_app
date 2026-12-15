
import 'package:flutter/material.dart';
import 'screens/users_screen.dart';

void main() {
  runApp(const CollegioApp());
}

class CollegioApp extends StatelessWidget {
  const CollegioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Collegio Santo Antonio Maria Zaccaria',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
        useMaterial3: true,
      ),

      home: const HomeScreen(),
    );
  }
}

// HOME SCREEN
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'COLLEGIO S.A.M.Z.',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              'Welcome to Collegio',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Student Management System',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,

                children: [
                  // STUDENTS
                  DashboardCard(
                    title: 'Students',
                    icon: Icons.people,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const UserScreen(),
                        ),
                      );
                    },
                  ),

                  // PROFILES
                  DashboardCard(
                    title: 'Profiles',
                    icon: Icons.person,
                    onTap: () {
                      showComingSoon(context, 'Profiles');
                    },
                  ),

                  // AUTHENTICATION
                  DashboardCard(
                    title: 'Authentication',
                    icon: Icons.lock,
                    onTap: () {
                      showComingSoon(context, 'Authentication');
                    },
                  ),

                  // SETTINGS
                  DashboardCard(
                    title: 'Settings',
                    icon: Icons.settings,
                    onTap: () {
                      showComingSoon(context, 'Settings');
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// COMING SOON MESSAGE
void showComingSoon(BuildContext context, String module) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('$module module coming soon'),
    ),
  );
}

// REUSABLE DASHBOARD CARD
class DashboardCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const DashboardCard({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,

      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(
              icon,
              size: 50,
              color: Colors.indigo,
            ),

            const SizedBox(height: 12),

            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
