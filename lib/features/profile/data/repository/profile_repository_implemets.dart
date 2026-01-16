import 'dart:io';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/profile/data/repository/profile_repository.dart';
import 'package:sbvc/features/profile/data/services/profile_service.dart';

class ProfileRepositoryImplemets extends ProfileRepository
{

  ProfileService profileService;

  ProfileRepositoryImplemets(this.profileService);

  @override
  Future<Resource> update(int id, File file) 
  {
    return profileService.updateImage(id, file);
  }
  
}