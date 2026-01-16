import 'package:sbvc/core/core_exports.dart';

abstract class UserRepository 
{
  Future<Resource> getUser();
  Future<bool> logout();
}