import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MaidManagerApp());
}

class MaidManagerApp extends StatelessWidget {
  const MaidManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Maid Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3659C9),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        cardTheme: CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Container(
                height: 64,
                width: 64,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(Icons.home_work_rounded,
                    size: 34, color: Theme.of(context).colorScheme.primary),
              ),
              const SizedBox(height: 28),
              Text('Maid Manager',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      )),
              const SizedBox(height: 8),
              Text(
                'Attendance, leave and salary management in one place.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.black54,
                    ),
              ),
              const SizedBox(height: 36),
              const Text('Choose your workspace',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              const SizedBox(height: 14),
              _RoleTile(
                icon: Icons.admin_panel_settings_rounded,
                title: 'Owner / Admin',
                subtitle: 'Manage staff, attendance and salary',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const DashboardScreen(isOwner: true)),
                ),
              ),
              const SizedBox(height: 12),
              _RoleTile(
                icon: Icons.person_rounded,
                title: 'Maid / Employee',
                subtitle: 'Mark attendance and request leave',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const DashboardScreen(isOwner: false)),
                ),
              ),
              const Spacer(),
              const Center(
                child: Text(
                  'EARLY DEVELOPMENT BUILD • NOT FOR REAL EMPLOYEE DATA',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 10, letterSpacing: 1.1, color: Colors.black45),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleTile extends StatelessWidget {
  const _RoleTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        leading: CircleAvatar(
          radius: 24,
          child: Icon(icon),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
        onTap: onTap,
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.isOwner});

  final bool isOwner;

  @override
  Widget build(BuildContext context) {
    final title = isOwner ? 'Owner Dashboard' : 'Employee Dashboard';
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            isOwner ? 'Business overview' : 'Your attendance',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 6),
          Text(isOwner
              ? 'Your staff and payroll tools will appear here.'
              : 'Your attendance and leave tools will appear here.'),
          const SizedBox(height: 20),
          if (isOwner) ...[
            const _InfoCard(
              icon: Icons.groups_rounded,
              title: 'Employee management',
              detail: 'Add, deactivate and review employee accounts.',
            ),
            const _InfoCard(
              icon: Icons.fact_check_rounded,
              title: 'Attendance',
              detail: 'Review daily attendance and correct records.',
            ),
            const _InfoCard(
              icon: Icons.payments_rounded,
              title: 'Salary and reports',
              detail: 'Calculate payable salary from attendance records.',
            ),
            const _InfoCard(
              icon: Icons.event_note_rounded,
              title: 'Leave requests',
              detail: 'Review requests and set approved leave as paid or unpaid.',
            ),
          ] else ...[
            const _InfoCard(
              icon: Icons.touch_app_rounded,
              title: 'Mark attendance',
              detail: 'Present and half-day options will be available here.',
            ),
            const _InfoCard(
              icon: Icons.calendar_month_rounded,
              title: 'My attendance history',
              detail: 'View only your own attendance records.',
            ),
            const _InfoCard(
              icon: Icons.event_available_rounded,
              title: 'Request leave',
              detail: 'Submit a date and optional reason for leave.',
            ),
          ],
          const SizedBox(height: 12),
          const Text(
            'This is the first UI foundation. Login, database and live calculations are not connected yet.',
            style: TextStyle(color: Colors.black54, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.title,
    required this.detail,
  });

  final IconData icon;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(detail),
        ),
      ),
    );
  }
}
