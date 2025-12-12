/// Nombre de la clase            : ShippingModel
/// Descripción de la clase       : Modelo para representar los tipos de envío disponibles.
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

class ShippingModel 
{
  final String type;
  final String? link;

  ShippingModel({
    required this.type,
    this.link,
  });

  factory ShippingModel.fromJson(Map<String, dynamic> json) {
    return ShippingModel(
      type: json['type'] ?? '', 
      link: json['link'],
    );
  }
}