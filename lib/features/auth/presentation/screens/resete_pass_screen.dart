/// Nombre de la clase            : ResetePassScreen
/// Descripción de la clase       : Pantalla para restablecer la contraseña.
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
import 'package:sbvc/features/auth/business/blocs/resete_pass_bloc.dart';
import 'package:sbvc/features/auth/business/events/resete_pass_event.dart';
import 'package:sbvc/features/auth/business/states/resete_pass_state.dart';
import 'package:sbvc/features/auth/presentation/widgets/resete_pass_content_widget.dart';

class ResetePassScreen extends StatefulWidget 
{
  const ResetePassScreen({super.key});

  @override
  State<ResetePassScreen> createState() => _ResetePassScreenState();
}

class _ResetePassScreenState extends State<ResetePassScreen> 
{

  @override
  void initState() 
  {
    super.initState();
    context.read<ResetePassBloc>().add(ResetePassInitEvent());
  }

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold(
      appBar: AppBar(title: Text('Restablecer contraseña'), centerTitle: true),
      body: BlocListener<ResetePassBloc, ResetePassState>(
        listener: (context, state) async
        {
          final response = state.response;
          if (response is Success) 
          {
            await showSuccessAlertWidget(context: context, message: response.data);
            if(context.mounted)
            {
              Navigator.pushNamedAndRemoveUntil(context, AppRoutes.initialRoute, (route) => false);
            }
          }else if(response is Error)
          {
            showErrorAlertWidget(context: context, message: response.message);
          }
        },
        child: BlocBuilder<ResetePassBloc, ResetePassState>(
          builder: (context, state) {
            if (state.response is Loading) 
            {
              return Center(
                child: CircularProgressIndicator(),
              );  
            }
            return ResetePassContentWidget(state: state);
          },
        ),
      ),
    );
  }
}
