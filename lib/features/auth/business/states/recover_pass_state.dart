/// Nombre de la clase            : RecoverPassState
/// Descripción de la clase       : Estado inmutable para el flujo de recuperación de contraseña. Almacena los valores de los campos (email) y la respuesta del servidor.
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

class RecoverPassState extends Equatable
{
  final GlobalKey<FormState>? formKey;
  final BlocFormItem email;
  final String? token;
  final Resource? response;

  const RecoverPassState({
    this.formKey, 
    this.email = const BlocFormItem(value: '', error: 'Ingresa el correo electronico'), 
    this.response, 
    this.token,
  });

  RecoverPassState copyWith({
    GlobalKey<FormState>? formKey, 
    BlocFormItem? email, 
    Resource? response, 
    String? token,
  })
  {
    return RecoverPassState(
      formKey: formKey,
      token: token,
      email: email ?? this.email,
      response: response,
    );
  }

  @override
  List<Object?> get props => [
    email, 
    response, 
    token,
  ];

}