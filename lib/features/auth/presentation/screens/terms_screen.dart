/// Nombre de la clase            : TermsScreen
/// Descripción de la clase       : Pantalla contenedora para la visualización de los Términos y Condiciones. Incluye la barra de navegación (AppBar) y el widget de contenido.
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
import 'package:sbvc/features/auth/presentation/widgets/terms_content_widget.dart';

class TermsScreen extends StatelessWidget 
{
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Términos y condiciones"),
      ),
      body: const TermsContentWidget(),
    );
  }
}