import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';

class AuthService {
  final _storage = const FlutterSecureStorage();
  final _localAuth = LocalAuthentication();
  static const _pinKey = 'master_pin';

  Future<bool> hasPin() async {
    final pin = await _storage.read(key: _pinKey);
    return pin != null;
  }

  Future<void> setPin(String pin) async {
    await _storage.write(key: _pinKey, value: pin);
  }

  Future<bool> authenticateWithPin(String inputPin) async {
    final savedPin = await _storage.read(key: _pinKey);
    return savedPin == inputPin;
  }

  Future<bool> authenticateWithBiometrics() async {
    final bool canAuthenticateWithBiometrics = await _localAuth.canCheckBiometrics;
    final bool canAuthenticate = canAuthenticateWithBiometrics || await _localAuth.isDeviceSupported();

    if (!canAuthenticate) return false;

    try {
      return await _localAuth.authenticate(
        localizedReason: 'Buka brankas password Anda',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
    } catch (e) {
      return false;
    }
  }
}
