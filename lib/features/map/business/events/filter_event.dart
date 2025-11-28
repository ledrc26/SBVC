/// Nombre de la clase            : FilterBloc
/// Descripción de la clase       : Eventos relacionados con el filtrado de tiendas en el mapa. Define las acciones que pueden desencadenar cambios en el estado del filtro.
/// Fecha de creación             : 17/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 17/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

abstract class FilterEvent
{

}

class FilterInitEvent extends FilterEvent
{
  
}

class GradeChanged extends FilterEvent
{
  final double grade;
  GradeChanged({required this.grade});
}

class TypeOfBusinessChanged extends FilterEvent
{
  final String typeOfBusiness;
  TypeOfBusinessChanged({required this.typeOfBusiness});
}

class OnlyOpenChanged extends FilterEvent
{
  final bool onlyOpen;
  OnlyOpenChanged({required this.onlyOpen});
}

class BillingChanged extends FilterEvent
{
  final bool billing;
  BillingChanged({required this.billing});
}

class PaymentMetodChanged extends FilterEvent
{
  final String paymentMetod;
  PaymentMetodChanged({required this.paymentMetod});
}

class SearchChanged extends FilterEvent
{
  final String search;
  SearchChanged({required this.search});
}

class LoadData extends FilterEvent
{
  final double grade;
  final String typeOfBusiness;
  final bool onlyOpen;
  final bool billing;
  final String paymentMetod;
  LoadData({
    required this.grade, 
    required this.typeOfBusiness, 
    required this.onlyOpen, 
    required this.billing, 
    required this.paymentMetod,
  });
}

class SearchStores extends FilterEvent
{
  final bool withPromotions;
  SearchStores(this.withPromotions);
}

class FilterReset extends FilterEvent
{

}

class IsActiveButtonChanged extends FilterEvent
{
}

class SavePromotions extends FilterEvent
{
  final int idPromotion; 
  final String nameUser;
  SavePromotions(this.idPromotion, this.nameUser);
}

class ReadPromotions extends FilterEvent
{
  String nameUser;
  ReadPromotions(this.nameUser);
}