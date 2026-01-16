import 'package:sbvc/core/repositories/user_repository.dart';

class LogoutUsecase 
{
  UserRepository userRepository;

  LogoutUsecase(this.userRepository);

  run() => userRepository.logout();
}