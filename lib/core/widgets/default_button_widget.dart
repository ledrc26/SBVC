/// Nombre de la clase            : DefaultButtonWidget
/// Descripción de la clase       : Botón estándar reutilizable que cumple con los lineamientos de diseño (altura 44px, radio 8px). Soporta modo con y sin ícono.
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

class DefaultButtonWidget extends StatelessWidget 
{
  final VoidCallback onPressed; 
  final String text;
  final Color color;
  final EdgeInsets margin;
  final TextStyle style;
  final Widget? icon;

  const DefaultButtonWidget({
    super.key, 
    required this.text, 
    required this.onPressed,
    this.icon, 
    this.style = const TextStyle(
      color: Colors.white, 
      fontSize: 16, 
      fontWeight: FontWeight.w600, 
    ), 
    this.color = const Color(0xFF000000), 
    this.margin = const EdgeInsets.only(bottom: 20, left: 20, right: 20),
  });

  @override
  Widget build(BuildContext context) 
  {
    return Container(
      height: 44,
      width: MediaQuery.of(context).size.width,
      margin: margin,
      child: icon != null
          ? ElevatedButton.icon(
              onPressed: onPressed, 
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                minimumSize: const Size(140, 44), 
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              icon: IconTheme(data: const IconThemeData(size: 24, color: Colors.white), child: icon!),
              label: Text(text, style: style),
            )
          : ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                minimumSize: const Size(140, 44), 
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(text, style: style),
            ),
    );
  }
}