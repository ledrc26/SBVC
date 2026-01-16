import 'dart:io';
import 'package:sbvc/core/core_exports.dart';

abstract class ProfileRepository 
{
  Future<Resource> update(int id, File file);
}