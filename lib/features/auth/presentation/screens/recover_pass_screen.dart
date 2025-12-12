/// Nombre de la clase            : RecoverPassScreen
/// Descripción de la clase       : Pantalla para recuperar la contraseña.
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
import 'package:sbvc/features/auth/business/states/recover_pass_state.dart';
import 'package:sbvc/features/auth/presentation/widgets/recover_pass_content_widget.dart';

class RecoverPassScreen extends StatelessWidget 
{
  const RecoverPassScreen({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold(
      appBar: AppBar(title: Text("Recuperar Contraseña")),
      body: BlocListener<RecoverPassBloc, RecoverPassState>(
        listener: (context, state) async
        {
          final response = state.response;
          if (response is Success) 
          {
            await showSuccessAlertWidget(context: context, message: response.data); 
            if (context.mounted) 
            {
              Navigator.pushNamed(context, AppRoutes.resetePass);  
            }
          }else if(response is Error)
          {
            showErrorAlertWidget(context: context, message: response.message);
          }
        },
        child: BlocBuilder<RecoverPassBloc, RecoverPassState>(
          builder: (context, state) {
            if (state.response is Loading) 
            {
              return Center(child: CircularProgressIndicator());
            }
            return RecoverPassContentWidget(state: state);
          },
        ),
      ),
    );
  }
}
