// lib/screens/medication_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class MedicationReminder {
  final int id;
  final String name;
  final String dosage;
  final String time;
  final String notes;
  bool taken;

  MedicationReminder({
    required this.id,
    required this.name,
    required this.dosage,
    required this.time,
    this.notes = '',
    this.taken = false,
  });
}

class MedicationScreen extends StatefulWidget {
  const MedicationScreen({super.key});

  @override
  State<MedicationScreen> createState() => _MedicationScreenState();
}

class _MedicationScreenState extends State<MedicationScreen> {
  final List<MedicationReminder> _upcomingReminders = [
    MedicationReminder(id: 1, name: 'Metformin', dosage: '500mg', time: '08:00', notes: 'Monitor blood sugar'),
    MedicationReminder(id: 2, name: 'Atorvastatin', dosage: '20mg', time: '20:00', notes: 'Take before bed'),
    MedicationReminder(id: 3, name: 'Vitamin D', dosage: '1000IU', time: '12:00', notes: ''),
  ];

  final List<MedicationReminder> _completedToday = [
    MedicationReminder(id: 4, name: 'Amlodipine', dosage: '5mg', time: '12:00', taken: true),
    MedicationReminder(id: 5, name: 'Lisinopril', dosage: '10mg', time: '08:00', notes: 'Take with breakfast', taken: true),
  ];

  void _handleMarkAsTaken(int id, {bool isUpcoming = true}) {
    setState(() {
      if (isUpcoming) {
        final index = _upcomingReminders.indexWhere((r) => r.id == id);
        if (index != -1) {
          final item = _upcomingReminders.removeAt(index);
          item.taken = true;
          item.time = DateTime.now().toLocal().toString().substring(11, 16); // Set current time for completion
          _completedToday.add(item);
          _completedToday.sort((a, b) => a.time.compareTo(b.time)); // Keep sorted
        }
      } else {
        // This is for marking an already completed item as "Not Taken"
        final index = _completedToday.indexWhere((r) => r.id == id);
        if (index != -1) {
          final item = _completedToday.removeAt(index);
          item.taken = false;
          // You might want to revert its time or just add to upcoming without changing time
          _upcomingReminders.add(item);
          _upcomingReminders.sort((a, b) => a.time.compareTo(b.time)); // Keep sorted
        }
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(isUpcoming ? 'Medication marked as taken.' : 'Medication marked as not taken.')),
    );
  }

  void _handleAddReminder() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add New Reminder functionality will open a form/modal.')),
    );
    // Placeholder for opening a form/modal to add new reminder
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(LucideIcons.menu, color: Theme.of(context).appBarTheme.iconTheme?.color),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Text(
          'Medication Reminders',
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: ElevatedButton.icon(
              onPressed: _handleAddReminder,
              icon: const Icon(LucideIcons.plus, size: 16),
              label: Text(
                'Add New Reminder',
                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                elevation: 2,
              ),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: Theme.of(context).primaryColor,
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'VitalsGuard',
                    style: GoogleFonts.inter(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Health Monitoring',
                    style: GoogleFonts.ptSans(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(LucideIcons.heart, color: Colors.white),
              title: Text('Dashboard', style: GoogleFonts.inter(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/dashboard');
              },
            ),
            ListTile(
              leading: Icon(LucideIcons.monitor, color: Colors.white),
              title: Text('Devices', style: GoogleFonts.inter(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/devices');
              },
            ),
            ListTile(
              leading: Icon(LucideIcons.bell, color: Colors.white),
              title: Text('Alerts Log', style: GoogleFonts.inter(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/alerts_log');
              },
            ),
            ListTile(
              leading: Icon(LucideIcons.pill, color: Colors.white),
              title: Text('Medication', style: GoogleFonts.inter(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/medication');
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Upcoming Reminders
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Upcoming Reminders',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: MediaQuery.of(context).size.width > 700 ? 2 : 1, // Responsive grid
                        crossAxisSpacing: 16.0,
                        mainAxisSpacing: 16.0,
                        childAspectRatio: 2.2, // Adjust aspect ratio as needed
                      ),
                      itemCount: _upcomingReminders.length,
                      itemBuilder: (context, index) {
                        final reminder = _upcomingReminders[index];
                        return MedicationReminderCard(
                          reminder: reminder,
                          onMarkAsTaken: () => _handleMarkAsTaken(reminder.id),
                          isUpcoming: true,
                        );
                      },
                    ),
                    if (_upcomingReminders.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: Text(
                          'No upcoming reminders.',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24.0),

            // Completed Today
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Completed Today',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: MediaQuery.of(context).size.width > 700 ? 2 : 1, // Responsive grid
                        crossAxisSpacing: 16.0,
                        mainAxisSpacing: 16.0,
                        childAspectRatio: 2.2, // Adjust aspect ratio as needed
                      ),
                      itemCount: _completedToday.length,
                      itemBuilder: (context, index) {
                        final reminder = _completedToday[index];
                        return MedicationReminderCard(
                          reminder: reminder,
                          onMarkAsTaken: () => _handleMarkAsTaken(reminder.id, isUpcoming: false),
                          isUpcoming: false,
                        );
                      },
                    ),
                    if (_completedToday.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: Text(
                          'No medications completed today.',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MedicationReminderCard extends StatelessWidget {
  final MedicationReminder reminder;
  final VoidCallback onMarkAsTaken;
  final bool isUpcoming;

  const MedicationReminderCard({
    super.key,
    required this.reminder,
    required this.onMarkAsTaken,
    required this.isUpcoming,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1, // Lighter shadow for individual cards
      color: reminder.taken ? Colors.green[50] : Colors.blue[50],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
        side: BorderSide(color: reminder.taken ? Colors.green[200]! : Colors.blue[200]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(LucideIcons.pill, size: 20, color: Theme.of(context).primaryColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${reminder.name} ${reminder.dosage}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey[800]),
                  ),
                ),
                if (reminder.taken)
                  Icon(LucideIcons.circleCheck, size: 24, color: Colors.green[500]),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(LucideIcons.alarmClock, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 8),
                Text(
                  'Time: ${reminder.time}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
                ),
              ],
            ),
            if (reminder.notes.isNotEmpty) ...[
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(LucideIcons.clipboardList, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Notes: ${reminder.notes}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[700]),
                    ),
                  ),
                ],
              ),
            ],
            const Spacer(), // Pushes the button to the bottom
            if (isUpcoming && !reminder.taken)
              Padding(
                padding: const EdgeInsets.only(top: 12.0),
                child: ElevatedButton.icon(
                  onPressed: onMarkAsTaken,
                  icon: const Icon(LucideIcons.clipboardCheck, size: 16),
                  label: Text(
                    'Mark as Taken',
                    style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                    elevation: 2,
                    minimumSize: const Size(double.infinity, 36), // Full width and fixed height
                  ),
                ),
              )
            else if (!isUpcoming && reminder.taken)
              Padding(
                padding: const EdgeInsets.only(top: 12.0),
                child: OutlinedButton.icon(
                  onPressed: onMarkAsTaken, // This will simulate "Mark as Not Taken" (moving back to upcoming)
                  icon: const Icon(LucideIcons.externalLink, size: 16, color: Colors.grey),
                  label: Text(
                    'Mark as Not Taken',
                    style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.grey[700]),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.grey[700],
                    side: BorderSide(color: Colors.grey[300]!),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                    minimumSize: const Size(double.infinity, 36),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
