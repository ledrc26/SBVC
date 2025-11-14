/// Nombre de la clase            : HomeEvent
/// Descripción de la clase       : Definición de eventos para el flujo de Menu de opciones. Incluye cambios en input (pageIndex).
/// Fecha de creación             : 10/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 10/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

abstract class HomeEvent {}

class ChangeDrawerPageHome extends HomeEvent
{
  final int pageIndex;
  ChangeDrawerPageHome({required this.pageIndex});
}

