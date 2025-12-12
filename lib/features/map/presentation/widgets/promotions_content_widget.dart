/// Nombre de la clase            : PromotionsContentWidget
/// Descripción de la clase       : Widget que muestra el contenido de las promociones de una tienda.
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
import 'package:sbvc/features/map/data/models/promotion_store_model.dart';

class PromotionsContentWidget extends StatefulWidget {

  final int id;
  const PromotionsContentWidget({super.key, required this.id});

  @override
  State<PromotionsContentWidget> createState() => _PromotionsContentWidgetState();
}

class _PromotionsContentWidgetState extends State<PromotionsContentWidget> {
  @override
  void initState() 
  {
    super.initState();
    context.read<StoreBloc>().add(GetPromotionStoreEvent(storeId: widget.id));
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
      padding: const EdgeInsets.only(top: 20),
      child: BlocBuilder<StoreBloc, StoreState>(
        builder: (context, state) 
        {
          final response = state.promotionStoreResource;
          
          if (response is Success) {
            final List<PromotionStoreModel> promotions = response.data;
            
            if(promotions.isEmpty)
            {
              return const Center(
                child: Text('No hay promociones disponibles'),
              );
            }
            
            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(), 
              itemCount: promotions.length,
              separatorBuilder: (context, index) => const SizedBox(height: 15), 
              itemBuilder: (context, index) {
                final PromotionStoreModel promotion = promotions[index];
                
                return Card(
                  elevation: 4, 
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                      GestureDetector(
                        onTap: () {
                          _showImageDialog(context, promotion.imageUrl);
                        },
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(15.0)),
                          child: SizedBox(
                            height: 200, 
                            width: double.infinity, 
                            child: Image.network(
                              promotion.imageUrl ?? '',
                              fit: BoxFit.cover, 
                              
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              },
                        
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  'assets/promocion.jpg',
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              promotion.heading ?? 'Sin título',
                              style: const TextStyle(
                                fontSize: 18, 
                                fontWeight: FontWeight.bold
                              ),
                            ),
                            const SizedBox(height: 8), 
                            Text(
                              promotion.description ?? '',
                              style: TextStyle(
                                fontSize: 14, 
                                color: Colors.grey[700]
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          } else if(response is Error)
          {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.local_offer_outlined, // Icono representativo de promociones
                      color: Colors.grey[400],
                      size: 64,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Este establecimiento no cuenta con promociones',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return const Center(
            child: CircularProgressIndicator(),
          );
          
        },
      )
    );
  }

  void _showImageDialog(BuildContext context, String? imageUrl) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withAlpha(230), 
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.zero,
          child: Stack(
            children: [
              Positioned.fill(
                child: InteractiveViewer(
                  panEnabled: true, 
                  minScale: 0.5,
                  maxScale: 4.0, 
                  child: Image.network(
                    imageUrl ?? '',
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        'assets/promocion.jpg',
                        fit: BoxFit.contain,
                      );
                    },
                  ),
                ),
              ),
              Positioned(
                top: 40,
                right: 20,
                child: CircleAvatar(
                  backgroundColor: Colors.black.withAlpha(128),
                  radius: 20,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}