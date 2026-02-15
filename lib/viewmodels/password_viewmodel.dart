import 'package:flutter/material.dart';
import 'package:passger/data/entity/password_entity.dart';
import 'package:passger/data/repository/password_repository.dart';

class PasswordViewModel extends ChangeNotifier {
  final PasswordRepository _repository = PasswordRepository();

  // "LiveData" equivalent using ValueNotifier
  final ValueNotifier<List<PasswordEntity>> passwords =
      ValueNotifier<List<PasswordEntity>>([]);
  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(false);
  final ValueNotifier<String?> errorMessage = ValueNotifier<String?>(null);

  PasswordViewModel() {
    loadPasswords();
  }

  Future<void> loadPasswords() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      passwords.value = await _repository.getPasswords();
    } catch (e) {
      errorMessage.value = "Gagal memuat password: $e";
    } finally {
      isLoading.value = false;
      notifyListeners();
    }
  }

  Future<void> addPassword({
    required String title,
    required String username,
    required String password,
    required String category,
  }) async {
    final entry = PasswordEntity(
      title: title,
      username: username,
      password: password,
      category: category,
      updatedAt: DateTime.now(),
    );
    try {
      await _repository.addPassword(entry);
      await loadPasswords();
    } catch (e) {
      errorMessage.value = "Gagal menambah password: $e";
      notifyListeners();
    }
  }

  Future<void> updatePassword(PasswordEntity entry) async {
    try {
      await _repository
          .updatePassword(entry.copyWith(updatedAt: DateTime.now()));
      await loadPasswords();
    } catch (e) {
      errorMessage.value = "Gagal memperbarui password: $e";
      notifyListeners();
    }
  }

  Future<void> deletePassword(int id) async {
    try {
      await _repository.deletePassword(id);
      await loadPasswords();
    } catch (e) {
      errorMessage.value = "Gagal menghapus password: $e";
      notifyListeners();
    }
  }

  Future<void> search(String query) async {
    if (query.isEmpty) {
      return loadPasswords();
    }
    isLoading.value = true;
    try {
      passwords.value = await _repository.searchPasswords(query);
    } catch (e) {
      errorMessage.value = "Pencarian gagal: $e";
    } finally {
      isLoading.value = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    passwords.dispose();
    isLoading.dispose();
    errorMessage.dispose();
    super.dispose();
  }
}
