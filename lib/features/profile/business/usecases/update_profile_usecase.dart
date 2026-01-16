import 'dart:io';
import 'package:sbvc/features/profile/data/repository/profile_repository.dart';

class UpdateProfileUsecase 
{
  ProfileRepository profileRepository;
  UpdateProfileUsecase(this.profileRepository);

  run(int id, File file) => profileRepository.update(id, file);
}