// lib/screens/login_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Placeholder for AuthService
// import 'package:carevibe/services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() {
      _isLoading = true;
    });
    // Placeholder for Firebase Authentication logic
    // try {
    //   await AuthService().signInWithEmailAndPassword(
    //     _emailController.text,
    //     _passwordController.text,
    //   );
    //   if (mounted) {
    //     Navigator.of(context).pushReplacementNamed('/dashboard');
    //   }
    // } catch (e) {
    //   if (mounted) {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       SnackBar(content: Text('Login failed: $e')),
    //     );
    //   }
    // } finally {
    //   setState(() {
    //     _isLoading = false;
    //   });
    // }

    // Simulate login for now
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      Navigator.of(context).pushReplacementNamed('/dashboard'); // Navigate to dashboard
    }
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor, // Blue background for login
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'CareVibe',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                'Health Monitoring & Alert',
                textAlign: TextAlign.center,
                style: GoogleFonts.ptSans(
                  fontSize: 20,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 48.0),
              // Login Card
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Login',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.gray[800]),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24.0),
                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.email_outlined, color: Colors.blueAccent),
                        ),
                      ),
                      const SizedBox(height: 16.0),
                      TextField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock_outline, color: Colors.blueAccent),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.visibility_off, color: Colors.grey),
                            onPressed: () {
                              // Toggle password visibility (implement state for this)
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 24.0),
                      _isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : ElevatedButton(
                              onPressed: _login,
                              child: const Text('Login'),
                            ),
                      const SizedBox(height: 16.0),
                      TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Forgot password functionality will be implemented here.')),
                          );
                        },
                        child: Text(
                          'Forgot password?',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.blueAccent),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
