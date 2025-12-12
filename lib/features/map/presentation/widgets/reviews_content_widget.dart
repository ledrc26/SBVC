/// Nombre de la clase            : ReviewsContentWidget
/// Descripción de la clase       : Widget para mostrar y gestionar las reseñas de una tienda.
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
import 'package:sbvc/features/map/business/events/store_event.dart';
import 'package:sbvc/features/map/business/states/store_state.dart';
import 'package:sbvc/features/map/data/models/review_model.dart';
import 'package:sbvc/features/map/data/models/reviews_store_model.dart';


class ReviewsContentWidget extends StatefulWidget {
  final int storeId;
  const ReviewsContentWidget({super.key, required this.storeId});

  @override
  State<ReviewsContentWidget> createState() => _ReviewsContentWidgetState();
}

class _ReviewsContentWidgetState extends State<ReviewsContentWidget> {
  final TextEditingController _commentController = TextEditingController();
  int _currentRating = 0;

  @override
  void initState() {
    super.initState();
    context.read<StoreBloc>().add(GetReviewsStoreEvent(storeId: widget.storeId));
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  ImageProvider _getImageProvider(String? url) {
    
    if (url != null && url.isNotEmpty) {
      return NetworkImage(url);
    }
    return const AssetImage('assets/profile.png');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Colors.grey,
              width: 1.5,
              style: BorderStyle.solid,
            ),
          ),
        ),
        padding: const EdgeInsets.only(top: 20, left: 15, right: 15, bottom: 20),
        child: BlocBuilder<StoreBloc, StoreState>(
          builder: (context, state) {
            return Column(
              children: [
                const Text(
                  'Reseñas',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),

                if (state.reviewsStoreResource is Success) ...[
                  _buildContent(
                      (state.reviewsStoreResource as Success).data as ReviewsStoreModel),
                ],

                if (state.reviewsStoreResource is Loading)
                  const Center(child: CircularProgressIndicator()),
                  
                if (state.reviewsStoreResource is Error)
                  const Center(child: Text('Error al cargar las reseñas')),
              ],
            );
          },
        ));
  }

  Widget _buildContent(ReviewsStoreModel model) {
    return Column(
      children: [
        if (model.userHasReviewed == true && model.userReview != null)
          _buildMyReviewItem(model.userReview!)
        else
          _buildReviewInputSection(),

        const Divider(height: 30, thickness: 1),
        
        if (model.reviews != null && model.reviews!.isNotEmpty)
          ...model.reviews!.map((review) => _buildOtherReviewItem(review))
        else
          const Padding(
            padding: EdgeInsets.all(10.0),
            child: Text("Sé el primero en opinar (si no has opinado ya).", style: TextStyle(color: Colors.grey)),
          ),
      ],
    );
  }

  Widget _buildMyReviewItem(ReviewModel review) { 
    print('imagen en opiniones: ${review.urlImage}');
    return Card(
      color: Colors.blue.shade50, 
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: CircleAvatar(
          backgroundColor: Colors.blue.shade50,
          
          backgroundImage: _getImageProvider(review.urlImage),
          onBackgroundImageError: (_, __) {
          },
        ),
        title: Text(
          'Tu reseña', 
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: List.generate(
                5,
                (index) => Icon(
                  index < (review.score ?? 0) ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 16,
                ),
              ),
            ),
            if (review.timeAgo != null)
              Text(
                review.timeAgo!,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            const SizedBox(height: 5),
            Text(review.comment ?? ''),
          ],
        ),
        trailing: PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert),
          onSelected: (String result) {
            if (result == 'edit') {
              Navigator.pushNamed(context, AppRoutes.reviewUpdate);
            } else if (result == 'delete') 
            {
              context.read<StoreBloc>().add(DeleteReviewStore(storeId: widget.storeId));
            }
          },
          itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
            const PopupMenuItem<String>(
              value: 'edit',
              child: Row(children: [Icon(Icons.edit, size: 20), SizedBox(width: 8), Text('Editar')]),
            ),
            const PopupMenuItem<String>(
              value: 'delete',
              child: Row(children: [Icon(Icons.delete, size: 20), SizedBox(width: 8), Text('Eliminar')]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewInputSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Califica tu experiencia:", style: TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (index) {
            return IconButton(
              icon: Icon(
                index < _currentRating ? Icons.star : Icons.star_border,
                color: Colors.amber,
                size: 30,
              ),
              onPressed: () {
                setState(() {
                  if (_currentRating == index + 1) {
                    _currentRating = 0;
                  } else {
                    _currentRating = index + 1;
                  }
                });
              },
            );
          }),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: _commentController,
          
          decoration: InputDecoration(
            hintText: 'Escribe un comentario...',
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Color(0xff494949),
                width: 1,
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            filled: true,
            fillColor: Colors.grey.shade100,
          ),
          maxLines: 3,
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: DefaultButtonWidget(
            text: 'Publicar reseña', 
            onPressed: ()
            {
              if (_commentController.text.isNotEmpty) 
              {
                context.read<StoreBloc>().add(
                  SubmitReviewStore(
                    storeId: widget.storeId,
                    comment: _commentController.text,
                    rating: _currentRating,
                  ),
                );
                _commentController.text = '';
                setState(() {
                  _currentRating = 0;
                });
              } else {
                showErrorAlertWidget(context: context, message: "Por favor escribe un comentario.");
              }
            }
          )
        )
      ],
    );
  }

  Widget _buildOtherReviewItem(dynamic review) 
  {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.white,
        backgroundImage: _getImageProvider(review.urlImage),
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              '${review.name} ${review.lastName ?? ''}',
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (review.timeAgo != null)
            Text(
              review.timeAgo!,
              style: TextStyle(color: Colors.grey.shade500, fontSize: 11, fontWeight: FontWeight.normal),
            ),
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(
              5,
              (index) => Icon(
                index < (review.score ?? 0) ? Icons.star : Icons.star_border,
                color: Colors.amber,
                size: 14, 
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            review.comment ?? '',
            style: const TextStyle(color: Colors.black87),
          ),
        ],
      ),
    );
  }
}