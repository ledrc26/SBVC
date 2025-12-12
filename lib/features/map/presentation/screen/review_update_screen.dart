/// Nombre de la clase            : ReviewUpdateScreen
/// Descripción de la clase       : Pantalla para actualizar una reseña de una tienda.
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

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/map/business/blocs/store_bloc.dart';
import 'package:sbvc/features/map/data/models/review_model.dart';
import 'package:sbvc/features/map/presentation/widgets/review_update_widget.dart';

class ReviewUpdateScreen extends StatelessWidget {
  const ReviewUpdateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ReviewModel review = (context.read<StoreBloc>().state.reviewsStoreResource as Success).data.userReview;
    return Scaffold(
      appBar: AppBar(),
      body: ReviewUpdateWidget(rating: review.score?? 0, comment: review.comment ?? '', idStore: (context.read<StoreBloc>().state.storeResource as Success).data.id),
    );
  }
}