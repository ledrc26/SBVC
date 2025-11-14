/// Nombre de la clase            : LoginScreen
/// Descripción de la clase       : Pantalla principal de autenticación. Gestiona el estado del login (Carga, Éxito, Error) y la navegación post-login.
/// Fecha de creación             : 04/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 04/11/2025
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
import 'package:sbvc/features/auth/business/blocs/login_bloc.dart';
import 'package:sbvc/features/auth/business/events/login_event.dart';
import 'package:sbvc/features/auth/business/states/login_state.dart';
import 'package:sbvc/features/auth/presentation/widgets/login_content_widget.dart';

class LoginScreen extends StatefulWidget 
{
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState()
  {
    return _LoginScreenState();
  }
}

class _LoginScreenState extends State<LoginScreen> 
{
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() 
  {
    super.initState();
    context.read<LoginBloc>().add(LoginInitEvent());
  }

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold(
      body: BlocListener<LoginBloc, LoginState>(
        listener: (context, state) 
        {
          final response = state.response;
          if (response is Error)
          {
            showErrorAlertWidget(context: context, message: response.message);
          }
          else if (response is Success)
          {
            final token = response.data as String;
            context.read<LoginBloc>().add(SaveUserSession(token: token));
            
            Navigator.pushNamedAndRemoveUntil(
              context, 
              AppRoutes.home, 
              (route) => false,
            );
          }
        },
        child: BlocBuilder<LoginBloc, LoginState>(
          builder: (context, state) 
          {
            final response = state.response;

            if (response is Loading) 
            {
              return const Center(
                child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Color(0xffDC6601))),
              );
            }else
            {
              return LoginContentWidget(state: state, formKey: _formKey);
            }
          },
        ),
      ),
    );
  }
}