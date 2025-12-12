/// Nombre de la clase            : ReviewModel
/// Descripción de la clase       : Modelo para representar las reseñas de una tienda.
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

class ReviewModel 
{
  int? id;  
  String? name;
  String? lastName;
  int? score;
  String? comment;
  String? urlImage;
  String? timeAgo;
  
  ReviewModel({
    this.id,
    this.name,
    this.lastName,
    this.score,
    this.comment,
    this.urlImage,
    this.timeAgo,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) => ReviewModel(
    id: json['id'],
    name: json['name'],
    lastName: json['lastName'],
    score: json['rating'] != null ? (json['rating'] as num).toInt() : null,
    comment: json['comment'],
    urlImage: json['image'],
    timeAgo: json['time_ago'],
  );
}