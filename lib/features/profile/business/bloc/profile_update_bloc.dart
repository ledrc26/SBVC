import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/auth/auth_exports.dart';
import 'package:sbvc/features/profile/business/bloc/profile_update_event.dart';
import 'package:sbvc/features/profile/business/bloc/profile_update_state.dart';
import 'package:sbvc/features/profile/business/usecases/profile_usecase.dart';

class ProfileUpdateBloc extends Bloc<ProfileUpdateEvent, ProfileUpdateState>
{

  final formKey = GlobalKey<FormState>();
  final ProfileUsecase profileUsecase;
  AuthUsecases authUsecases;


  ProfileUpdateBloc(this.profileUsecase, this.authUsecases): super(ProfileUpdateState())
  {

    on<PickImage>((event, emit) async
    {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      print('image: $image');
      if (image != null) 
      {
        emit(
          state.copyWith(
            image: File(image.path),
          )
        );
        
      }
    });

    on<TakePhoto>((event, emit) async
    {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.camera);
      if (image != null) 
      {
        emit(
          state.copyWith(
            image: File(image.path),
          )
        );
        
      }
    });

    on<FormSubmit>((event, emit) async
    {
      File image = state.image!;
      emit(
        state.copyWith(
          response: Loading(),
        )
      );
      print('image: ${state.image}');
      Resource response = await profileUsecase.update.run(event.id, image);
      emit(
        state.copyWith(
          response: response,
          image: null
        )
      );
    });

    on<ResetImage>((event, emit) {
      emit(
        state.copyWith(
          image: null
        )
      );
    });
  }
}