/// Nombre de la clase            : RegisterState
/// Descripción de la clase       : Estado inmutable para el flujo de registro. Almacena los valores de los campos (nombre, apellido, teléfono, email, password), la aceptación de términos y la respuesta del servidor.
/// Fecha de creación             : 07/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 07/11/2025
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

class RegisterState extends Equatable
{
  final GlobalKey<FormState>? formKey;
  final BlocFormItem name;
  final BlocFormItem lastname;
  final BlocFormItem phone;
  final BlocFormItem email;
  final BlocFormItem password;
  final BlocFormItem terms;
  final Resource? response;

  const RegisterState({
    this.name = const BlocFormItem(error: 'Ingresa tu nombre'), 
    this.lastname = const BlocFormItem(error: 'Ingresa tus apellidos'),
    this.phone = const BlocFormItem(error: 'Ingresa tu telefono'), 
    this.email = const BlocFormItem(error: 'Ingresa el correo electronico'), 
    this.password = const BlocFormItem(error: 'Ingresa la contraseña'), 
    this.terms = const BlocFormItem(value: false ,error: "Debes aceptar los terminos y condiciones"), 
    this.formKey, 
    this.response});

  toUser() => UserModel(
    name: name.value,
    lastname: lastname.value,
    phone: phone.value,
    email: email.value,
    password: password.value
  );

  RegisterState copyWith({
    GlobalKey<FormState>? formKey, 
    BlocFormItem? name, 
    BlocFormItem? lastname, 
    BlocFormItem? phone, 
    BlocFormItem? passwo, 
    BlocFormItem? email, 
    BlocFormItem? password, 
    BlocFormItem? terms, 
    Resource? response
  })
  {
    return RegisterState(
      name: name ?? this.name,
      lastname: lastname ?? this.lastname,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      password: password ?? this.password,
      terms: terms ?? this.terms,
      response: response,
      formKey: formKey
    );
  }

  @override
  List<Object?> get props => [
    email, 
    password, 
    response, 
    name, 
    lastname, 
    phone, 
    terms
  ];
}