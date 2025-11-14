/// Nombre de la clase            : showErrorAlertWidget
/// Descripción de la clase       : Función global para mostrar un diálogo de alerta de error. Utiliza diseño estandarizado con icono rojo, mensaje centrado y botón de cierre.
/// Fecha de creación             : 06/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 06/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:flutter/material.dart';

Future<void> showErrorAlertWidget({
  required BuildContext context, 
  String title = 'Opss...', 
  String message = 'Ha ocurrido un error inesperado. Por favor, intenta de nuevo más tarde.',
}) async 
{
  return showDialog(
    context: context, 
    builder: (BuildContext context)
    {
      return AlertDialog(
        title: const Icon(
          Icons.error_outline_rounded,
          color: Colors.red,
          size: 40,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            SizedBox(height: 8,),
            Text(message, textAlign: TextAlign.center)
          ],
        ),
        actions: <Widget>[
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey,
                foregroundColor: Colors.white,
                minimumSize: const Size(100, 36),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              }, 
              child: Text("OK")
            ),
          ),
        ],
      );
    },
  );  
}