import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/core/events/user_event.dart';
import 'package:sbvc/core/states/user_state.dart';
import 'package:sbvc/core/usecases/logout_usecase.dart';
import 'package:sbvc/core/usecases/user_usecase.dart';

class UserBloc extends Bloc<UserEvent, UserState>
{
  UserUsecase userUsecase;
  LogoutUsecase logout;
  UserBloc(this.userUsecase, this.logout):super(UserState()) 
  {
    on<UserInitEvent>((event, emit) async
    {
      Resource response = await userUsecase.run();
      UserModel? user;
      if (response is Success) 
      {
          user = response.data;
      }
      
      emit(
        state.copyWith(
          user: user,
          response: response
        )
      );
    });

    on<Logout>((event, emit) async
    {
      await logout.run();
    });
  }
}