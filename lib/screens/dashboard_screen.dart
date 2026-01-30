// lib/screens/dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:carevibe/widgets/health_metric_card.dart'; // Reusable health metric card
import 'package:google_fonts/google_fonts.dart'; // For specific font usage
import 'package:lucide_icons/lucide_icons.dart'; // For Lucide icons

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Mock data for health metrics
  String _heartRate = '72';
  String _bloodPressure = '120/80';
  String _oxygenLevel = '98';
  bool _fallDetected = false; // State for fall detection alert

  final TextEditingController _insightHeartRateController = TextEditingController();
  final TextEditingController _insightBloodPressureController = TextEditingController();
  final TextEditingController _insightActivityController = TextEditingController();
  String _generatedInsight = '';
  bool _isGenerating = false;

  @override
  void initState() {
    super.initState();
    // Simulate real-time data updates and fall detection
    _simulateHealthData();
    // Simulate a fall detected after some time
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _fallDetected = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _insightHeartRateController.dispose();
    _insightBloodPressureController.dispose();
    _insightActivityController.dispose();
    super.dispose();
  }

  void _simulateHealthData() {
    // In a real app, this would come from the connected Bluetooth device
    // Simulate updates every 10 seconds
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted) {
        setState(() {
          _heartRate = (70 + (DateTime.now().second % 15)).toString(); // 70-84 bpm
          _oxygenLevel = (95 + (DateTime.now().second % 4)).toString(); // 95-98%
          final systolic = 110 + (DateTime.now().second % 20); // 110-129
          final diastolic = 70 + (DateTime.now().second % 10); // 70-79
          _bloodPressure = '$systolic/$diastolic';
        });
        _simulateHealthData(); // Call itself recursively for continuous updates
      }
    });
  }

  Future<void> _generateInsights() async {
    setState(() {
      _isGenerating = true;
      _generatedInsight = '';
    });

    final prompt =
        'Generate a personalized health insight based on the following data: Heart Rate: ${_insightHeartRateController.text} bpm, Blood Pressure: ${_insightBloodPressureController.text} mm Hg, Recent Activity: ${_insightActivityController.text}. Provide a concise recommendation or warning.';

    // Placeholder for Gemini API call
    // In a real Flutter app, you'd use a package like `http` or `dio` for API calls.
    // This is a simplified placeholder.
    await Future.delayed(const Duration(seconds: 3)); // Simulate API call

    setState(() {
      _generatedInsight =
          "Based on your input, your health metrics are within a healthy range. Remember to maintain regular activity and hydration for optimal well-being.";
      _isGenerating = false;
    });
  }

  void _handleNotifyFamily() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Notifying family members...')),
    );
    // Implement actual notification logic here (e.g., Firebase Cloud Messaging)
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(LucideIcons.menu, color: Theme.of(context).appBarTheme.iconTheme?.color),
            onPressed: () => Scaffold.of(context).openDrawer(), // Open drawer
          ),
        ),
        title: Text(
          'Dashboard',
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
        centerTitle: false, // Align title to left as in web app
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: ElevatedButton.icon(
              onPressed: _handleNotifyFamily,
              icon: const Icon(LucideIcons.bell, size: 16),
              label: Text(
                'Notify Family',
                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[500], // Red button as in web app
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
        backgroundColor: Theme.of(context).primaryColor, // Blue background for drawer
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
                Navigator.pop(context); // Close the drawer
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
            // Fall Detected Alert Bar
            if (_fallDetected)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 16.0),
                decoration: BoxDecoration(
                  color: Colors.red[100],
                  border: Border(left: BorderSide(color: Colors.red[500]!, width: 4)),
                  borderRadius: BorderRadius.circular(8.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      spreadRadius: 1,
                      blurRadius: 3,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Icon(LucideIcons.alertTriangle, color: Colors.red[700], size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Fall Detected!',
                            style: GoogleFonts.inter(
                              color: Colors.red[700],
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Check on the user immediately. If this is a false alarm, you can dismiss this message.',
                            style: GoogleFonts.ptSans(color: Colors.red[700], fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(LucideIcons.x, color: Colors.red[700]),
                      onPressed: () {
                        setState(() {
                          _fallDetected = false; // Dismiss alert
                        });
                      },
                    ),
                  ],
                ),
              ),

            // Vitals Display
            GridView.count(
              crossAxisCount: MediaQuery.of(context).size.width > 700 ? 3 : 1, // Responsive grid
              crossAxisSpacing: 16.0,
              mainAxisSpacing: 16.0,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(), // Disable scrolling of the grid
              children: [
                HealthMetricCard(
                  icon: LucideIcons.heart,
                  title: 'Heart Rate',
                  value: '$_heartRate bpm',
                  color: Colors.red[500]!,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Viewing Heart Rate details')),
                    );
                  },
                ),
                HealthMetricCard(
                  icon: LucideIcons.droplet,
                  title: 'Blood Pressure',
                  value: '$_bloodPressure mmHg',
                  color: Colors.blue[500]!,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Viewing Blood Pressure details')),
                    );
                  },
                ),
                HealthMetricCard(
                  icon: LucideIcons.thermometer,
                  title: 'Oxygen Level (SpO2)',
                  value: '$_oxygenLevel %',
                  color: Colors.green[500]!,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Viewing Oxygen Level details')),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 24.0),

            // Personalized Health Insights
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(LucideIcons.lightbulb, color: Colors.yellow[600], size: 28),
                        const SizedBox(width: 8),
                        Text(
                          'Personalized Health Insights',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Enter your recent health data to get AI-powered insights and recommendations.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _insightHeartRateController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Heart Rate (bpm)',
                        hintText: 'e.g., 70',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _insightBloodPressureController,
                      decoration: const InputDecoration(
                        labelText: 'Blood Pressure (SYS/DIA)',
                        hintText: 'e.g., 120/80',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _insightActivityController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Describe your physical activity in the last 24 hours...',
                        hintText: 'e.g., Light walk for 30 minutes, 8 hours sleep',
                      ),
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: _isGenerating
                          ? const CircularProgressIndicator()
                          : ElevatedButton(
                              onPressed: _generateInsights,
                              child: Text(
                                'Generate Insights',
                                style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                            ),
                    ),
                    if (_generatedInsight.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 24.0),
                        child: Container(
                          padding: const EdgeInsets.all(16.0),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(8.0),
                            border: Border.all(color: Colors.blue[200]!),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(LucideIcons.lightbulb, color: Colors.blue[700], size: 20),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Insight:',
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.blue[800]),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _generatedInsight,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.blue[800]),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24.0),
          ],
        ),
      ),
    );
  }
}
