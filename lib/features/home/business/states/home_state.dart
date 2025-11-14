/// Nombre de la clase            : HomeState
/// Descripción de la clase       : Estado inmutable para el flujo de del menu de opciones. Almacena en que opcion esta el usuario.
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

import 'package:equatable/equatable.dart';

class HomeState extends Equatable
{
  final int pageIndex;
  const HomeState({this.pageIndex = 0});

  HomeState copyWith({int? pageIndex})
  {
    return HomeState(pageIndex: pageIndex ?? this.pageIndex);
  }
  
  @override
  List<Object?> get props => [pageIndex];
}