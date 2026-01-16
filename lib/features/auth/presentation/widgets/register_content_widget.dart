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
  const RegisterContentWidget({super.key, required this.state});

  @override
  Widget build(BuildContext context) 
  {
    final heigth = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Form(
      key: state.formKey,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [ 
              SizedBox(
                height: heigth * 0.02,
                width: width,
              ),
              Image.asset(
                'assets/logo_comidas_png_2.png',
                width: 150,
              ),
              const SizedBox(height: 5,),
              Text(
                "¡Unete!",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
              ),
              DefaultTextFieldWidget(
                value: state.name.value,
                text: "Nombre(s)", 
                icon: Icons.person, 
                onChanged: (text)
                {
                  context.read<RegisterBloc>().add(NameChanged(name: BlocFormItem(value: text)));
                },
                validator: state.name.error,
              ),
              DefaultTextFieldWidget(
                value: state.lastname.value,
                text: "Apellido(s)", 
                icon: Icons.person_outline, 
                onChanged: (text)
                {
                  context.read<RegisterBloc>().add(LastnameChanged(lastname: BlocFormItem(value: text)));
                },
                validator: state.lastname.error,
              ),
              DefaultTextFieldWidget(
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10)
                ],
                value: state.phone.value,
                text: "Numero de telefono",
                margin: EdgeInsets.only(top: 15, left: 20, right: 20), 
                icon: Icons.call_outlined, 
                onChanged: (text)
                {
                  context.read<RegisterBloc>().add(PhoneChanged(phone: BlocFormItem(value: text)));
                },
                validator: state.phone.error,
              ),
              DefaultTextFieldWidget(
                value: state.email.value,
                text: "Correo electronico", 
                margin: EdgeInsets.only(top: 15, left: 20, right: 20),
                icon: Icons.mail_outlined, 
                onChanged: (text)
                {
                  context.read<RegisterBloc>().add(EmailChanged(email: BlocFormItem(value: text)));
                },
                validator: state.email.error,
              ),
              DefaultTextFieldWidget(
                isPassword: true,
                value: state.password.value,
                text: "Contraseña", 
                icon: Icons.lock_outlined, 
                margin: EdgeInsets.only(top: 15, left: 20, right: 20),
                onChanged: (text)
                {
                  context.read<RegisterBloc>().add(PasswordChanged(password: BlocFormItem(value: text)));
                },
                validator: state.password.error,
              ),
              SizedBox(height: 5,),
              Row(
                children: [
                  Transform.scale(
                    scale: 1.11,
                    child: Checkbox(
                      value: state.terms.value, 
                      onChanged: (bool? value)
                      {
                        context.read<RegisterBloc>().add(TermsChanged(terms: BlocFormItem(value: value!)));
                      },
                      activeColor: Color(0xff0096d1),
                    ),
                  ),
                  GestureDetector(
                    onTap: () 
                    {
                      context.read<RegisterBloc>().add(TermsChanged(terms: BlocFormItem(value: !(state.terms.value!))));
                    },
                    child: Text(
                      "Aceptas los ",
                    ),
                  ),
                  GestureDetector(
                    onTap: () 
                    {
                      Navigator.pushNamed(context, AppRoutes.terms);
                    },
                    child: Text(
                      "Terminos y condiciones",
                      style: TextStyle(
                        color: Color(0xff0096d1),
                        decoration: TextDecoration.underline,
                        decorationColor: Color(0xff0096d1),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15,),
              DefaultButtonWidget(
                text: "Crear Cuenta", 
                onPressed: ()
                {
                  if (state.formKey!.currentState!.validate()) 
                  {
                    if (!state.terms.value)
                    {
                      showErrorAlertWidget(context: context, message: state.terms.error!);
                    }else
                    {
                      context.read<RegisterBloc>().add(FormSubmit());
                    }
                  }
                },
              ),
              Container(
                margin: EdgeInsets.symmetric(vertical: 20,),
                height: 2,
                width: width * 0.8,
                color: Color.fromARGB(255, 199, 190, 190),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "¿Ya tienes cuenta? ", 
                      style: TextStyle(
                        color: Colors.black, 
                        fontSize: 14,                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           
                      ),
                    ),
                    GestureDetector(
                      onTap: ()
                      {
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        "Inicia Sesión",
                        style: TextStyle(
                          color: Color(0xff0096d1), 
                          fontWeight: FontWeight.w800,
                          decoration: TextDecoration.underline, 
                          decorationColor: Color(0xff0096d1),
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