/// Nombre de la clase            : PromotionStoreModel
/// Descripción de la clase       : Modelo para representar las promociones de una tienda.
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

class PromotionStoreModel 
{
  final int? id;
  final String? heading;
  final String? description;
  final String? imageUrl;

  PromotionStoreModel({
    this.id,
    this.heading,
    this.description,
    this.imageUrl,
  });

  factory PromotionStoreModel.fromJson(Map<String, dynamic> json) 
  {
    return PromotionStoreModel(
      id: json['id'] as int?,
      heading: json['heading'] as String?,
      description: json['description'] as String?,
      imageUrl: json['image'] as String?,
    );
  }
}