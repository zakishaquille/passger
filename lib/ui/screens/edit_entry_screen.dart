import 'package:flutter/material.dart';
import 'package:passger/data/entity/password_entity.dart';
import 'package:passger/viewmodels/password_viewmodel.dart';
import 'package:passger/ui/widgets/password_generator_sheet.dart';

class EditEntryScreen extends StatefulWidget {
  final PasswordEntity? entry;

  const EditEntryScreen({super.key, this.entry});

  @override
  State<EditEntryScreen> createState() => _EditEntryScreenState();
}

class _EditEntryScreenState extends State<EditEntryScreen> {
  final _viewModel = PasswordViewModel();
  final _titleController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _categoryController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    if (widget.entry != null) {
      _titleController.text = widget.entry!.title;
      _usernameController.text = widget.entry!.username;
      _passwordController.text = widget.entry!.password;
      _categoryController.text = widget.entry!.category;
    }
  }

  void _save() async {
    final title = _titleController.text.trim();
    final password = _passwordController.text.trim();

    if (title.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Judul dan Password tidak boleh kosong'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    try {
      if (widget.entry == null) {
        await _viewModel.addPassword(
          title: title,
          username: _usernameController.text.trim(),
          password: password,
          category: _categoryController.text.trim().isEmpty
              ? 'Umum'
              : _categoryController.text.trim(),
        );
      } else {
        await _viewModel.updatePassword(
          widget.entry!.copyWith(
            title: title,
            username: _usernameController.text.trim(),
            password: password,
            category: _categoryController.text.trim(),
          ),
        );
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  void _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Entry?'),
        content: const Text('Tindakan ini tidak dapat dibatalkan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('BATAL'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('HAPUS', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true && widget.entry?.id != null) {
      await _viewModel.deletePassword(widget.entry!.id!);
      if (mounted) Navigator.pop(context);
    }
  }

  void _showGenerator() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => PasswordGeneratorSheet(
        onGenerated: (pass) => setState(() => _passwordController.text = pass),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.entry == null ? 'Tambah Baru' : 'Detail Entry'),
        actions: [
          if (widget.entry != null)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: _delete,
            ),
          TextButton(
            onPressed: _save,
            child: const Text(
              'Simpan',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildField('Judul', _titleController, Icons.title),
            const SizedBox(height: 20),
            _buildField(
              'Username / Email',
              _usernameController,
              Icons.person_outline,
            ),
            const SizedBox(height: 20),
            _buildPasswordField(),
            const SizedBox(height: 20),
            _buildField(
              'Kategori (misal: Media Sosial)',
              _categoryController,
              Icons.category_outlined,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        floatingLabelBehavior: FloatingLabelBehavior.always,
      ),
    );
  }

  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        TextField(
          controller: _passwordController,
          obscureText: _obscurePassword,
          decoration: InputDecoration(
            labelText: 'Password',
            prefixIcon: const Icon(Icons.vpn_key_outlined),
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword ? Icons.visibility : Icons.visibility_off,
              ),
              onPressed: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            floatingLabelBehavior: FloatingLabelBehavior.always,
          ),
        ),
        TextButton.icon(
          onPressed: _showGenerator,
          icon: const Icon(Icons.refresh, size: 16),
          label: const Text('Generate Password'),
        ),
      ],
    );
  }
}
