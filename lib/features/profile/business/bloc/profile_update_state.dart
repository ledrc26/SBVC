import 'dart:io';
import 'package:equatable/equatable.dart';
import 'package:sbvc/core/core_exports.dart';

class ProfileUpdateState extends Equatable
{
  final Resource? response;
  final File? image;

  const ProfileUpdateState({this.response, this.image});

  
  ProfileUpdateState copyWith({Resource? response, File? image})
  {
    return ProfileUpdateState(
      response: response,
      image: image,
    );
  }

  @override
  List<Object?> get props => [response, image];
}