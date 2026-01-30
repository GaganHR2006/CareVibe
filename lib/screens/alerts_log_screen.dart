// lib/screens/alerts_log_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class Alert {
  final String type;
  final String timestamp;
  final String details;
  final String severity;
  final IconData icon;
  final Color color;

  const Alert({
    required this.type,
    required this.timestamp,
    required this.details,
    required this.severity,
    required this.icon,
    required this.color,
  });
}

class AlertsLogScreen extends StatelessWidget {
  const AlertsLogScreen({super.key});

  // Mock alerts data matching the web app screenshot
  final List<Alert> _alerts = const [
    Alert(
      type: 'Fall Detected',
      timestamp: 'Jun 15, 2025 at 4:17 PM',
      details: 'Potential fall detected in the living room.',
      severity: 'Critical',
      icon: LucideIcons.alertTriangle,
      color: Colors.red,
    ),
    Alert(
      type: 'High Heart Rate',
      timestamp: 'Jun 15, 2025 at 1:17 PM',
      details: 'Heart rate reached 130 bpm during rest.',
      severity: 'Warning',
      icon: LucideIcons.heart,
      color: Colors.orange,
    ),
    Alert(
      type: 'Medication Missed',
      timestamp: 'Jun 14, 2025 at 6:17 PM',
      details: 'Morning dose of Metformin missed.',
      severity: 'Warning',
      icon: LucideIcons.pill,
      color: Colors.orange,
    ),
    Alert(
      type: 'Low Oxygen',
      timestamp: 'Jun 13, 2025 at 6:17 PM',
      details: 'Oxygen saturation dropped to 90%.',
      severity: 'Critical',
      icon: LucideIcons.droplet,
      color: Colors.red,
    ),
    Alert(
      type: 'System Info',
      timestamp: 'Jun 12, 2025 at 6:17 PM',
      details: 'Device battery low, please charge.',
      severity: 'Info',
      icon: LucideIcons.shieldAlert,
      color: Colors.blue,
    ),
  ];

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
          'Alerts Log',
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Notifying family members...')),
                );
              },
              icon: const Icon(LucideIcons.bell, size: 16),
              label: Text(
                'Notify Family',
                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[500],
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
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recorded Alerts',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Review all health and system alerts triggered by VitalsGuard.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 16),
                    // Table Header
                    LayoutBuilder(
                      builder: (context, constraints) {
                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(minWidth: constraints.maxWidth),
                            child: DataTable(
                              columnSpacing: 12.0,
                              dataRowHeight: 60.0,
                              headingRowColor: WidgetStateProperty.all(Colors.grey[50]),
                              columns: [
                                DataColumn(label: Text('Type', style: Theme.of(context).textTheme.labelSmall)),
                                DataColumn(label: Text('Timestamp', style: Theme.of(context).textTheme.labelSmall)),
                                DataColumn(label: Text('Details', style: Theme.of(context).textTheme.labelSmall)),
                                DataColumn(label: Text('Severity', style: Theme.of(context).textTheme.labelSmall)),
                                DataColumn(label: Text('', style: Theme.of(context).textTheme.labelSmall)), // For arrow icon
                              ],
                              rows: _alerts.map((alert) {
                                return DataRow(cells: [
                                  DataCell(Row(
                                    children: [
                                      Icon(alert.icon, size: 16, color: alert.color),
                                      const SizedBox(width: 8),
                                      Text(alert.type, style: Theme.of(context).textTheme.bodyMedium),
                                    ],
                                  )),
                                  DataCell(Text(alert.timestamp, style: Theme.of(context).textTheme.bodySmall)),
                                  DataCell(Text(alert.details, style: Theme.of(context).textTheme.bodySmall)),
                                  DataCell(
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: alert.severity == 'Critical'
                                            ? Colors.red[100]
                                            : alert.severity == 'Warning'
                                                ? Colors.orange[100]
                                                : Colors.blue[100],
                                        borderRadius: BorderRadius.circular(999),
                                      ),
                                      child: Text(
                                        alert.severity,
                                        style: GoogleFonts.ptSans(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: alert.severity == 'Critical'
                                              ? Colors.red[800]
                                              : alert.severity == 'Warning'
                                                  ? Colors.orange[800]
                                                  : Colors.blue[800],
                                        ),
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    IconButton(
                                      icon: Icon(LucideIcons.chevronRight, size: 18, color: Colors.blue[600]),
                                      onPressed: () {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('Viewing details for: ${alert.type}')),
                                        );
                                      },
                                    ),
                                  ),
                                ]);
                              }).toList(),
                            ),
                          ),
                        );
                      },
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
