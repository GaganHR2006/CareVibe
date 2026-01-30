// lib/screens/devices_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart'; // For Lucide icons

class DevicesScreen extends StatefulWidget {
  const DevicesScreen({super.key});

  @override
  State<DevicesScreen> createState() => _DevicesScreenState();
}

class _DevicesScreenState extends State<DevicesScreen> {
  final List<Map<String, String>> _pairedDevices = [
    {
      'id': '1',
      'name': 'Wellness Tracker X1',
      'type': 'Watch',
      'lastSync': '2 mins ago',
      'status': 'Connected'
    },
    {
      'id': '2',
      'name': 'HealthBand Pro',
      'type': 'Band',
      'lastSync': '1 day ago',
      'status': 'Disconnected'
    },
  ];

  void _handlePairNewDevice() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Initiating new device pairing process...')),
    );
    // Placeholder for actual Bluetooth/device pairing logic
    // This would involve flutter_blue_plus scanning and connecting.
  }

  void _handleDeviceOption(String deviceId, String option) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Option \'$option\' selected for device ID: $deviceId')),
    );
    // Placeholder for actual device management logic (e.g., disconnect, forget)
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
          'Manage Devices',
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
            },
            void ListTile(
              leading = Icon(LucideIcons.bell, color: Colors.white),
              title = Text('Alerts Log', style: GoogleFonts.inter(color: Colors.white)),
              onTap = () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/alerts_log');
              },
            ),
            void ListTile(
              leading = Icon(LucideIcons.pill, color: Colors.white),
              title = Text('Medication', style: GoogleFonts.inter(color: Colors.white)),
              onTap = () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/medication');
              },
            ),
          ],
        ),
      ),
      body: void SingleChildScrollView(
        padding = const EdgeInsets.all(16.0),
        child = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Pair New Device Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pair New Device',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Connect your Bluetooth health band or smartwatch to VitalsGuard.\nEnsure your device is in pairing mode and nearby.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: _handlePairNewDevice,
                        icon: const Icon(Icons.add_circle_outline, size: 24),
                        label: Text(
                          'Pair New Health Device',
                          style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24.0),

            // Paired Devices Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Paired Devices',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Manage your connected health monitoring devices.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 16),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _pairedDevices.length,
                      itemBuilder: (context, index) {
                        final device = _pairedDevices[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: Container(
                            padding: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                              color: Colors.grey[50],
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(color: Colors.grey[200]!),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 64,
                                  height: 64,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[200],
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      device['type'] == 'Watch' ? LucideIcons.watch : LucideIcons.activity, // changed from LucideIcons.bracelet
                                      size: 36,
                                      color: Colors.grey[500],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        device['name']!,
                                        style: Theme.of(context).textTheme.titleMedium,
                                      ),
                                      Text(
                                        '${device['type']} - Last sync: ${device['lastSync']}',
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[500]),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          device['status'] == 'Connected' ? LucideIcons.wifi : LucideIcons.wifiOff,
                                          size: 16,
                                          color: device['status'] == 'Connected' ? Colors.green[600] : Colors.red[600],
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          device['status']!,
                                          style: GoogleFonts.ptSans(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                            color: device['status'] == 'Connected' ? Colors.green[600] : Colors.red[600],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    TextButton(
                                      onPressed: () => _handleDeviceOption(device['id']!, 'options'),
                                      child: Text(
                                        'Options',
                                        style: GoogleFonts.ptSans(
                                          fontSize: 13,
                                          color: Colors.blue[600],
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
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
