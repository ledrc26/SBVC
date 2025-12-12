/// Nombre de la clase            : RecoverPassContentWidget
/// Descripción de la clase       : Widget que contiene el formulario para recuperar la contraseña.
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

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/auth/business/blocs/recover_pass_bloc.dart';
import 'package:sbvc/features/auth/business/events/recover_pass_event.dart';
import 'package:sbvc/features/auth/business/states/recover_pass_state.dart';

class RecoverPassContentWidget extends StatelessWidget 
{
  final RecoverPassState state;
  const RecoverPassContentWidget({super.key, required this.state});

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
                height: heigth * 0.15,
                width: width,
              ),
              Image.asset(
                'assets/logo_comidas_png_2.png',
                width: 150,
              ),
              const SizedBox(height: 5,),
              Text(
                "¿Olvidaste tu contraseña?",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                ),
              ),
              DefaultTextFieldWidget(
                value: state.email.value,
                text: "Correo electronico", 
                icon: Icons.mail_outlined, 
                onChanged: (text)
                {
                  context.read<RecoverPassBloc>().add(EmailChanged(email: BlocFormItem(value: text)));
                },
                validator: state.email.error,
              ),
              SizedBox(height: 20,),
              DefaultButtonWidget(
                text: "Solicitar codigo", 
                onPressed: ()
                {
                  if (state.formKey!.currentState!.validate()) 
                  {
                    context.read<RecoverPassBloc>().add(FormSubmit());
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}