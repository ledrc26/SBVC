/// Nombre de la clase            : ReviewsStoreModel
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

import 'package:sbvc/features/map/data/models/review_model.dart';

class ReviewsStoreModel 
{
  final List<ReviewModel>? reviews;
  final bool userHasReviewed;
  final ReviewModel? userReview;

  ReviewsStoreModel({
    this.reviews,
    this.userHasReviewed = false,
    this.userReview,
  }); 

  factory ReviewsStoreModel.fromJson(Map<String, dynamic> json) => ReviewsStoreModel(
    reviews: (json['reviews_list'] as List).map((item) => ReviewModel.fromJson(item)).toList(),
    userHasReviewed: json['user_has_reviewed'] ?? false,
    userReview: json['user_review'] != null ? ReviewModel.fromJson(json['user_review']) : null,
  );
}