/// Nombre de la clase            : RegisterContentWidget
/// Descripción de la clase       : Estructura visual del formulario de registro. Contiene los campos de datos personales, validación de términos y navegación al login.
/// Fecha de creación             : 05/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 05/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/auth/business/blocs/register_bloc.dart';
import 'package:sbvc/features/auth/business/events/register_event.dart';
import 'package:sbvc/features/auth/business/states/register_state.dart';

class RegisterContentWidget extends StatelessWidget 
{
  final RegisterState state;

  static const Color primaryColor = Color(0xffDC6601); 
  static const Color linkColor = Color(0xff0096d1); 
  static const Color dividerColor = Color(0xFFC7BEBE);

  const RegisterContentWidget({super.key, required this.state});

  @override
  Widget build(BuildContext context) 
  {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Form(
      key: state.formKey, 
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [ 
              SizedBox(height: screenHeight * 0.02, width: screenWidth),
              Image.asset(
                'assets/logo_comidas_png_2.png',
                width: 150,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 10),
              const Text(
                "¡Únete!",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 28, 
                  color: Colors.black,
                ),
              ),
              
              const SizedBox(height: 20),

              DefaultTextFieldWidget(
                value: state.name.value,
                text: "Nombre(s)", 
                icon: Icons.person, 
                onChanged: (text) {
                  context.read<RegisterBloc>().add(NameChanged(name: BlocFormItem(value: text)));
                },
                validator: state.name.error,
              ),
              
              DefaultTextFieldWidget(
                value: state.lastname.value,
                text: "Apellido(s)", 
                icon: Icons.person_outline, 
                margin: const EdgeInsets.only(top: 15),
                onChanged: (text) {
                  context.read<RegisterBloc>().add(LastnameChanged(lastname: BlocFormItem(value: text)));
                },
                validator: state.lastname.error,
              ),
              
              DefaultTextFieldWidget(
                keyboardType: TextInputType.phone,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)],
                value: state.phone.value,
                text: "Número de teléfono", 
                margin: const EdgeInsets.only(top: 15), 
                icon: Icons.call_outlined, 
                onChanged: (text) {
                  context.read<RegisterBloc>().add(PhoneChanged(phone: BlocFormItem(value: text)));
                },
                validator: state.phone.error,
              ),
              
              DefaultTextFieldWidget(
                value: state.email.value,
                text: "Correo electrónico", 
                margin: const EdgeInsets.only(top: 15),
                icon: Icons.mail_outlined, 
                onChanged: (text) {
                  context.read<RegisterBloc>().add(EmailChanged(email: BlocFormItem(value: text)));
                },
                validator: state.email.error,
              ),
              
              DefaultTextFieldWidget(
                isPassword: true,
                value: state.password.value,
                text: "Contraseña", 
                icon: Icons.lock_outlined, 
                margin: const EdgeInsets.only(top: 15),
                onChanged: (text) {
                  context.read<RegisterBloc>().add(PasswordChanged(password: BlocFormItem(value: text)));
                },
                validator: state.password.error,
              ),
              
              const SizedBox(height: 15),
              
              Row(
                children: [
                  Transform.scale(
                    scale: 1.1,
                    child: Checkbox(
                      value: state.terms.value, 
                      onChanged: (bool? value) {
                        if (value != null) 
                        {
                          context.read<RegisterBloc>().add(TermsChanged(terms: BlocFormItem(value: value)));
                        }
                      },
                      activeColor: linkColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)), 
                    ),
                  ),
                  Expanded( 
                    child: Wrap(
                      children: [
                        GestureDetector(
                          onTap: () {
                            context.read<RegisterBloc>().add(TermsChanged(terms: BlocFormItem(value: !state.terms.value)));
                          },
                          child: const Text("Aceptas los ", style: TextStyle(fontSize: 14)),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, AppRoutes.terms); 
                          },
                          child: const Text(
                            "Términos y condiciones",
                            style: TextStyle(
                              color: linkColor,
                              decoration: TextDecoration.underline,
                              decorationColor: linkColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              
              DefaultButtonWidget(
                text: "Crear Cuenta", 
                color: primaryColor,
                margin: EdgeInsets.zero,
                onPressed: () {
                  if (state.formKey!.currentState!.validate()) 
                  {
                    if (!state.terms.value)
                    {
                      showErrorAlertWidget(context: context, message: state.terms.error ?? "Debes aceptar los términos");
                    }
                    else
                    {
                      context.read<RegisterBloc>().add(FormSubmit());
                    }
                  }
                },
              ),
              
              Container(
                margin: const EdgeInsets.symmetric(vertical: 25),
                height: 1, 
                width: screenWidth * 0.8,
                color: dividerColor,
              ),
              
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "¿Ya tienes cuenta? ", 
                      style: TextStyle(
                        color: Colors.black, 
                        fontSize: 14,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop(); 
                      },
                      child: const Text(
                        "Inicia Sesión",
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}