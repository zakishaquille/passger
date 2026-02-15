import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:passger/services/auth_service.dart';
import 'package:passger/ui/screens/home_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _authService = AuthService();
  final _pinController = TextEditingController();
  bool _isSettingPin = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _checkInitialState();
  }

  Future<void> _checkInitialState() async {
    final hasPin = await _authService.hasPin();
    if (!hasPin) {
      setState(() => _isSettingPin = true);
    } else {
      // Try biometric automatically
      _tryBiometric();
    }
  }

  Future<void> _tryBiometric() async {
    final success = await _authService.authenticateWithBiometrics();
    if (success) {
      _navigateToHome();
    }
  }

  void _navigateToHome() {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const HomeScreen()));
  }

  Future<void> _handleAction() async {
    final pin = _pinController.text;
    if (pin.length != 4) {
      setState(() => _error = 'PIN harus 4 angka');
      return;
    }

    if (_isSettingPin) {
      await _authService.setPin(pin);
      _navigateToHome();
    } else {
      final success = await _authService.authenticateWithPin(pin);
      if (success) {
        _navigateToHome();
      } else {
        setState(() => _error = 'PIN salah');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(
                Icons.lock_outline,
                size: 80,
                color: Color(0xFFAA3929),
              ),
              const SizedBox(height: 32),
              Text(
                _isSettingPin ? 'Buat PIN Master' : 'Buka Brankas',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _isSettingPin
                    ? 'PIN ini akan digunakan untuk melindungi semua password Anda.'
                    : 'Masukkan PIN master Anda untuk melanjutkan.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 48),
              TextField(
                controller: _pinController,
                obscureText: true,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                inputFormatters: [LengthLimitingTextInputFormatter(4)],
                decoration: InputDecoration(
                  hintText: 'xxxx',
                  errorText: _error,
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: const TextStyle(fontSize: 24, letterSpacing: 8),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _handleAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFAA3929),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Text(_isSettingPin ? 'SIMPAN' : 'BUKA'),
              ),
              if (!_isSettingPin) ...[
                const SizedBox(height: 16),
                TextButton.icon(
                  onPressed: _tryBiometric,
                  icon: const Icon(Icons.fingerprint),
                  label: const Text('Gunakan Biometrik'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
