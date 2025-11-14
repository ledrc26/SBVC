/// Nombre de la clase            : RegisterScreen
/// Descripción de la clase       : Pantalla de registro de usuarios. Gestiona el ciclo de vida de la creación de cuenta, alertas de éxito/error y reseteo del formulario.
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
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/auth/business/blocs/register_bloc.dart';
import 'package:sbvc/features/auth/business/events/register_event.dart';
import 'package:sbvc/features/auth/business/states/register_state.dart';
import 'package:sbvc/features/auth/presentation/widgets/register_content_widget.dart';

class RegisterScreen extends StatefulWidget 
{
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState()
  {
    return _RegisterScreenState();
  }
}

class _RegisterScreenState extends State<RegisterScreen> 
{
  @override
  void initState() 
  {
    super.initState();
    context.read<RegisterBloc>().add(RegisterInitEvent());
  }

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold(
      body: BlocListener<RegisterBloc, RegisterState>(
        listener: (context, state) async {
          final response = state.response;
          
          if (response is Error)
          {
            showErrorAlertWidget(
              context: context,
              message: response.message,
            );
          } 
          else if (response is Success)
          {
            await showSuccessAlertWidget(context: context, message: response.data);
            
            if (context.mounted) 
            {
              context.read<RegisterBloc>().add(FormResete());
            }
          }
        },
        child: BlocBuilder<RegisterBloc, RegisterState>(
          builder: (context, state) {
            final response = state.response;
            
            if (response is Loading) 
            {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xffDC6601)), 
                ),
              );
            }
            return RegisterContentWidget(
              state: state,
            );
          },
        ),
      ),
    );
  }
}