import 'package:sbvc/core/repositories/user_repository.dart';

class UserUsecase 
{
  UserRepository userRepository;
  UserUsecase(this.userRepository);
  run() => userRepository.getUser();
}