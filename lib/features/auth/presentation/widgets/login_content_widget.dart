/// Nombre de la clase            : LoginContentWidget
/// Descripción de la clase       : Estructura visual del formulario de login. Integra los campos de texto, validaciones y navegación a recuperación/registro.
/// Fecha de creación             : 04/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 04/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        : 08/12/2025
/// Folio de mantenimiento        : 0006
/// Tipo de mantenimiento         : Mejora
/// Descripción del mantenimiento : Se ajustaron los márgenes y espaciados para mejorar la apariencia en diferentes tamaños de pantalla.
/// Responsable                   : Eduardo de Rosas Carlos
/// Revisor                       : Josué Sánchez Domínguez

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/auth/business/blocs/login_bloc.dart';
import 'package:sbvc/features/auth/business/events/login_event.dart';
import 'package:sbvc/features/auth/business/states/login_state.dart';

class LoginContentWidget extends StatelessWidget 
{
  final LoginState state;
  final GlobalKey<FormState> formKey;
  static const Color linkColor = Color(0xff0096d1);
  static const Color dividerColor = Color(0xFFC7BEBE);

  const LoginContentWidget({
    super.key, 
    required this.state, 
    required this.formKey
  });

  @override
  Widget build(BuildContext context) 
  {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Form(
      key: formKey,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20), 
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [ 
              SizedBox(height: screenHeight * 0.1),
              Image.asset(
                'assets/logo_comidas_png_2.png',
                width: 150,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 10),
              const Text(
                "¡Bienvenido!",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 28, 
                  color: Colors.black,
                ),
              ),
              
              const SizedBox(height: 30),
              DefaultTextFieldWidget(
                value: state.email.value,
                text: "Correo electrónico", 
                icon: Icons.mail_outline, 
                margin: const EdgeInsets.only(bottom: 20), 
                onChanged: (text) {
                  context.read<LoginBloc>().add(EmailChanged(email: BlocFormItem(value: text)));
                },
                validator: state.email.error,
              ),
              DefaultTextFieldWidget(
                isPassword: true,
                value: state.password.value,
                margin: const EdgeInsets.only(bottom: 20),
                text: "Contraseña", 
                icon: Icons.lock_outline, 
                onChanged: (text) {
                  context.read<LoginBloc>().add(PasswordChanged(password: BlocFormItem(value: text)));
                },
                validator: state.password.error,
              ),
              
              const SizedBox(height: 10),
              DefaultButtonWidget(
                text: "Iniciar Sesión", 
                color: const Color(0xffDC6601), 
                margin: EdgeInsets.zero, 
                onPressed: () {
                  if (formKey.currentState!.validate()) 
                  {
                    context.read<LoginBloc>().add(FormSubmit());
                  }
                },
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 1,
                    width: 20,
                    color: Colors.black,
                  ),
                  const SizedBox(width: 5),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.recoverPass);
                    },
                    child: const Text(
                      "¿Olvidaste tu contraseña?",
                      style: TextStyle(
                        color: linkColor,
                        decoration: TextDecoration.underline,
                        decorationColor: linkColor,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Container(
                    height: 1,
                    width: 20,
                    color: Colors.black,
                  ),
                ],
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 40),
                height: 2,
                width: screenWidth * 0.8,
                color: dividerColor,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("¿No tienes cuenta? ", style: TextStyle(color: Colors.black, fontSize: 14)),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.register);
                    },
                    child: const Text(
                      "Regístrate", 
                      style: TextStyle(
                        color: linkColor, 
                        fontWeight: FontWeight.w800,
                        decoration: TextDecoration.underline, 
                        decorationColor: linkColor,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}