/// Nombre de la clase            : ResetePassContentWidget
/// Descripción de la clase       : Widget que contiene el formulario para restablecer la contraseña.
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
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/auth/business/blocs/recover_pass_bloc.dart';
import 'package:sbvc/features/auth/business/blocs/resete_pass_bloc.dart';
import 'package:sbvc/features/auth/business/events/resete_pass_event.dart';
import 'package:sbvc/features/auth/business/states/resete_pass_state.dart';

class ResetePassContentWidget extends StatelessWidget 
{
  final ResetePassState state;
  const ResetePassContentWidget({super.key, required this.state});

  @override
  Widget build(BuildContext context) 
  {
    final size = MediaQuery.of(context).size;
    return Form(
      key: state.formKey,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: size.height * 0.1),

              Image.asset('assets/logo_comidas_png_2.png', width: 150),

              const SizedBox(height: 20),

              const Text(
                'Crea una nueva contraseña',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              DefaultTextFieldWidget(
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(6)
                ],
                text: 'Código de verificación',
                value: state.code.value,
                icon: Icons.pin_outlined,
                validator: state.code.error,
                onChanged: (text)
                {
                  context.read<ResetePassBloc>().add(CodeChanged(code: BlocFormItem(value: text)));
                },
              ),

              const SizedBox(height: 16),
              DefaultTextFieldWidget(
                text: 'Nueva contraseña',
                value: state.password.value,
                icon: Icons.lock_outline,
                isPassword: true,
                validator: state.password.error,
                onChanged: (text)
                {
                  context.read<ResetePassBloc>().add(PasswordChanged(password: BlocFormItem(value: text)));
                },
              ),

              const SizedBox(height: 16),
              DefaultTextFieldWidget(
                text: 'Confirmar contraseña',
                value: state.confirmPassword.value,
                icon: Icons.lock_outline,
                isPassword: true,
                validator: state.confirmPassword.error,
                onChanged: (text)
                {
                  context.read<ResetePassBloc>().add(ConfirmPasswordChanged(confirmPassword: BlocFormItem(value: text)));
                },
              ),

              const SizedBox(height: 30),
              DefaultButtonWidget(
                text: 'Restablecer contraseña',
                onPressed: () {
                  if (state.formKey!.currentState!.validate()) 
                  {
                    context.read<ResetePassBloc>().add(FormSubmit(token: context.read<RecoverPassBloc>().state.token!));
                  }
                },
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );

  }
}