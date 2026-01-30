// lib/screens/pair_device_screen.dart
import 'package:flutter/material.dart';
import 'package:carevibe/widgets/custom_button.dart';
// Placeholder for FlutterBluePlus
// import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class PairDeviceScreen extends StatefulWidget {
  const PairDeviceScreen({super.key});

  @override
  State<PairDeviceScreen> createState() => _PairDeviceScreenState();
}

class _PairDeviceScreenState extends State<PairDeviceScreen> {
  bool _isConnecting = false;
  String _connectionStatus = 'Place your device close to pair via Bluetooth';

  Future<void> _connectDevice() async {
    setState(() {
      _isConnecting = true;
      _connectionStatus = 'Searching for devices...';
    });

    // Placeholder for Bluetooth pairing logic using flutter_blue_plus
    // try {
    //   // Scan for devices
    //   await FlutterBluePlus.instance.startScan(timeout: const Duration(seconds: 4));
    //   var scanResults = await FlutterBluePlus.instance.scanResults.first;
    //   if (scanResults.isNotEmpty) {
    //     // Find your specific device by name or service UUID
    //     BluetoothDevice? targetDevice;
    //     for (ScanResult r in scanResults) {
    //       if (r.device.name == 'CareVibe Health Band') { // Replace with actual device name
    //         targetDevice = r.device;
    //         break;
    //       }
    //     }

    //     if (targetDevice != null) {
    //       setState(() {
    //         _connectionStatus = 'Connecting to ${targetDevice.name}...';
    //       });
    //       await targetDevice.connect();
    //       setState(() {
    //         _connectionStatus = 'Device connected successfully!';
    //       });
    //       if (mounted) {
    //         Navigator.of(context).pushReplacementNamed('/dashboard');
    //       }
    //     } else {
    //       setState(() {
    //         _connectionStatus = 'Device not found. Please try again.';
    //       });
    //     }
    //   } else {
    //     setState(() {
    //       _connectionStatus = 'No Bluetooth devices found.';
    //     });
    //   }
    // } catch (e) {
    //   setState(() {
    //     _connectionStatus = 'Connection failed: $e';
    //   });
    // } finally {
    //   await FlutterBluePlus.instance.stopScan();
    //   setState(() {
    //     _isConnecting = false;
    //   });
    // }

    // Simulate connection for now
    await Future.delayed(const Duration(seconds: 3));
    setState(() {
      _connectionStatus = 'Device connected successfully!';
    });
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      Navigator.of(context).pushReplacementNamed('/dashboard'); // Navigate to dashboard
    }
    setState(() {
      _isConnecting = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Pair Device',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  Icons.watch, // Represents a health band
                  size: 150,
                  color: Theme.of(context).primaryColor,
                ),
                if (_isConnecting)
                  const SizedBox(
                    width: 180,
                    height: 180,
                    child: CircularProgressIndicator(
                      strokeWidth: 6,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blueAccent),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 48.0),
            Text(
              _connectionStatus,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 48.0),
            _isConnecting
                ? const SizedBox.shrink() // Hide button during connection
                : CustomButton(
                    text: 'Connect',
                    onPressed: _connectDevice,
                  ),
          ],
        ),
      ),
    );
  }
}
