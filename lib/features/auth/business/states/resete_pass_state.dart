/// Nombre de la clase            : ResetePassState
/// Descripción de la clase       : Estado inmutable para el flujo de reseteo de contraseña. Almacena los valores de los campos (código, contraseña, confirmación) y la respuesta del servidor.
/// Fecha de creación             : 01/12/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 01/12/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:sbvc/core/core_exports.dart';

class ResetePassState extends Equatable
{
  final GlobalKey<FormState>? formKey;
  final BlocFormItem code;
  final BlocFormItem password;
  final BlocFormItem confirmPassword;
  final Resource? response;

  const ResetePassState({
    this.formKey, 
    this.code = const BlocFormItem(value: '', error: 'Ingresa un correo electronico valido'), 
    this.password = const BlocFormItem(value: '', error: 'Ingresa la nueva contraseña'), 
    this.confirmPassword = const BlocFormItem(value: '', error: 'Confirma la contraseña'), 
    this.response
  });

  ResetePassState copyWith({
    GlobalKey<FormState>? formKey, 
    BlocFormItem? code, 
    BlocFormItem? password, 
    BlocFormItem? confirmPassword, 
    Resource? response
  })
  {
    return ResetePassState(
      formKey: formKey,
      code: code ?? this.code,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      response: response
    );
  }

  @override
  List<Object?> get props => [
    code, 
    password, 
    confirmPassword, 
    response
  ];

}