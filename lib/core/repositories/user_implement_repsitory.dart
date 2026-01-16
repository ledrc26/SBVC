import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/core/repositories/user_repository.dart';
import 'package:sbvc/core/services/user_service.dart';

class UserImplementRepsitory extends UserRepository
{
  UserService userService;
  SharedPrefConecction sharefPref;
  UserImplementRepsitory(this.userService, this.sharefPref);

  @override
  Future<Resource> getUser() 
  {
    return userService.getUser();
  }

  @override
  Future<bool> logout() async
  {
    return await sharefPref.remove('user');
  }

}