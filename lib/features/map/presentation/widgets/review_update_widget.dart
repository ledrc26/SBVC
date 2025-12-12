/// Nombre de la clase            : ReviewUpdateWidget
/// Descripción de la clase       : Widget para actualizar una reseña de una tienda.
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

class ReviewUpdateWidget extends StatefulWidget {
  final int rating;
  final String comment;
  final int idStore;
  const ReviewUpdateWidget({super.key, required this.rating, required this.comment, required this.idStore});

  @override
  State<ReviewUpdateWidget> createState() => _ReviewUpdateWidgetState();
}

class _ReviewUpdateWidgetState extends State<ReviewUpdateWidget> {
  final TextEditingController _commentController = TextEditingController();
  int _currentRating = 0;

  @override
  void initState() 
  {
    super.initState();
    _currentRating = widget.rating;
    _commentController.text = widget.comment;

  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 10, left: 15, right: 15, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: const Text(
              "Editar comentario", 
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold
              )
            )
          ),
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
              onPressed: () async
              {
                if (_commentController.text.isNotEmpty) 
                {
                  if (_commentController.text != widget.comment || _currentRating != widget.rating) 
                  {
                    context.read<StoreBloc>().add(
                      UpdateReviewStore(
                        storeId: widget.idStore,
                        comment: _commentController.text,
                        rating: _currentRating,
                      ),
                    );
                    await showSuccessAlertWidget(context: context, message: 'Se actualizo tu calificacion');
                    if (context.mounted)
                    {
                      Navigator.pop(context);
                    }
                  }
                } else {
                  showErrorAlertWidget(context: context, message: "Por favor escribe un comentario.");
                }
              }
            )
          )
        ],
      ),
    );
  }
}