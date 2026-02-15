import 'package:passger/data/dao/password_dao.dart';
import 'package:passger/data/entity/password_entity.dart';

class PasswordRepository {
  final PasswordDao _passwordDao = PasswordDao();

  Future<int> addPassword(PasswordEntity password) =>
      _passwordDao.insert(password);

  Future<List<PasswordEntity>> getPasswords() => _passwordDao.getAll();

  Future<int> updatePassword(PasswordEntity password) =>
      _passwordDao.update(password);

  Future<int> deletePassword(int id) => _passwordDao.delete(id);

  Future<List<PasswordEntity>> searchPasswords(String query) =>
      _passwordDao.search(query);
}
