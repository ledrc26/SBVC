/// Nombre de la clase            : showSuccessAlertWidget
/// Descripción de la clase       : Función global para mostrar un diálogo de éxito. Utiliza diseño estandarizado con icono verde, mensaje centrado y botón de cierre.
/// Fecha de creación             : 07/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 07/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :
 
import 'package:flutter/material.dart';

Future<void> showSuccessAlertWidget({
  required BuildContext context,
  String title = 'Éxito',
  String message = 'Se realizó la acción de forma correcta',
}) async 
{
  return showDialog(
    context: context, 
    builder: (BuildContext context)
    {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Icon(
          Icons.check_circle_outline_rounded,
          color: Colors.green,
          size: 40,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14,),
            )
          ],
        ),
        actions: <Widget>[
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey,
                foregroundColor: Colors.white,
                elevation: 0,
                minimumSize: const Size(120, 44), 
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              }, 
              child: const Text("Aceptar", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            ),
          ),
          const SizedBox(height: 10),
        ],
      );
    },
  );  
}