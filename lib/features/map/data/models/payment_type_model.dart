/// Nombre de la clase            : PaymentTypeModel
/// Descripción de la clase       : Modelo para representar los tipos de pago disponibles.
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

class PaymentTypeModel 
{
  final int id;
  final String type;

  PaymentTypeModel({required this.id, required this.type});

  factory PaymentTypeModel.fromJson(Map<String, dynamic> json)
  {
    return PaymentTypeModel(
      id: json['id'] as int, 
      type: json['type'] as String
    );
  }
}