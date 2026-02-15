import 'dart:math';
import 'package:flutter/material.dart';

class PasswordGeneratorSheet extends StatefulWidget {
  final Function(String) onGenerated;

  const PasswordGeneratorSheet({super.key, required this.onGenerated});

  @override
  State<PasswordGeneratorSheet> createState() => _PasswordGeneratorSheetState();
}

class _PasswordGeneratorSheetState extends State<PasswordGeneratorSheet> {
  double _length = 12;
  bool _includeNumbers = true;
  bool _includeSymbols = true;
  String _generated = '';

  @override
  void initState() {
    super.initState();
    _generate();
  }

  void _generate() {
    const letters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    const numbers = '0123456789';
    const symbols = '!@#\$%^&*()_+=-';

    String chars = letters;
    if (_includeNumbers) chars += numbers;
    if (_includeSymbols) chars += symbols;

    final rand = Random();
    setState(() {
      _generated = List.generate(
        _length.toInt(),
        (index) => chars[rand.nextInt(chars.length)],
      ).join();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 48),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Password Generator',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              _generated,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                letterSpacing: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 24),
          Text('Panjang: ${_length.toInt()}'),
          Slider(
            value: _length,
            min: 8,
            max: 32,
            divisions: 24,
            onChanged: (val) {
              setState(() => _length = val);
              _generate();
            },
          ),
          SwitchListTile(
            title: const Text('Sertakan Angka'),
            value: _includeNumbers,
            onChanged: (val) {
              setState(() => _includeNumbers = val);
              _generate();
            },
          ),
          SwitchListTile(
            title: const Text('Sertakan Simbol'),
            value: _includeSymbols,
            onChanged: (val) {
              setState(() => _includeSymbols = val);
              _generate();
            },
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              widget.onGenerated(_generated);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFAA3929),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text('GUNAKAN PASSWORD INI'),
          ),
        ],
      ),
    );
  }
}
