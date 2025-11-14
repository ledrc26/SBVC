/// Nombre de la clase            : LoginState
/// Descripción de la clase       : Estado inmutable para el flujo de login. Almacena los valores de los campos (email y contraseña) y la respuesta del servidor.
/// Fecha de creación             : 06/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 06/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:equatable/equatable.dart';
import 'package:sbvc/core/core_exports.dart';

class LoginState extends Equatable
{
  final BlocFormItem email;
  final BlocFormItem password;
  final Resource? response;

  const LoginState({
    this.email = const BlocFormItem(error: 'Ingresa el correo electrónico'), 
    this.password = const BlocFormItem(error: 'Ingresa la contraseña'),
    this.response,
  });

  LoginState copyWith({
    BlocFormItem? email,
    BlocFormItem? password,
    Resource? response,
  })
  {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      response: response ?? this.response, 
    );
  }

  @override
  List<Object?> get props => [
    email, 
    password, 
    response
  ];
}