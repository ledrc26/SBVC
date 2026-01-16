import 'package:equatable/equatable.dart';
import 'package:sbvc/core/core_exports.dart';

class UserState extends Equatable
{
  final UserModel user;
  final Resource? response;

  const UserState({this.user = const UserModel(name: '', lastname: ''), this.response});

  UserState copyWith({UserModel? user, Resource? response})
  {
    return UserState(
      user: user?? this.user,
      response: response
    );
  }

  @override
  List<Object?> get props => [user, response];

}