/// Nombre de la clase            : MenuStoreModel
/// Descripción de la clase       : Modelo para representar el menú de una tienda.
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

class MenuStoreModel 
{
  int? id;
  String? name;
  String? description;
  String? imageUrl;
  double? price;

  MenuStoreModel({this.id, this.imageUrl, this.name, this.description, this.price});

  factory MenuStoreModel.fromJson(Map<String, dynamic> json)
  {
    return MenuStoreModel(
      id: json['id'] as int,
      imageUrl: json['image'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
    );
  }
}