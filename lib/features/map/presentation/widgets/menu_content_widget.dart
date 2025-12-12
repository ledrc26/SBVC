/// Nombre de la clase            : MenuContentWidget
/// Descripción de la clase       : Widget que muestra el contenido del menú de una tienda.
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
import 'package:sbvc/features/map/data/models/menu_store_model.dart';

class MenuContentWidget extends StatefulWidget {
  final int id;
  const MenuContentWidget({super.key, required this.id});

  @override
  State<MenuContentWidget> createState() => _MenuContentWidgetState();
}

class _MenuContentWidgetState extends State<MenuContentWidget> {

  @override
  void initState() 
  {
    super.initState();
    context.read<StoreBloc>().add(GetMenuStoreEvent(storeId: widget.id));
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
        builder: (context, state) {
          final response = state.menuStoreResource;
          
          if (response is Success) {
            final menu = response.data;
            if (menu.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text('Este establecimiento aún no ha publicado su menú.'),
                ),
              );
            }
            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(), 
              itemCount: menu.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final MenuStoreModel item = menu[index];
                
                return ListTile(
                  isThreeLine: true, 
                  leading: SizedBox(
                    width: 60, 
                    height: 60,
                    child: ClipRRect( 
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        item.imageUrl ?? '', 
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(15.0), 
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          );
                        },

                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset(
                            'assets/comida.jpg',
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                    ),
                  ),
                  
                  title: Text(
                    item.name ?? 'Sin nombre',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (item.description != null && item.description!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0, bottom: 4.0),
                          child: Text(
                            item.description!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                          ),
                        ),
                      Text(
                        '\$${item.price?.toStringAsFixed(2) ?? '0.00'}',
                        style: const TextStyle(
                          color: Colors.green, 
                          fontWeight: FontWeight.w600
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }else if(response is Error)
          {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.restaurant_menu, // Icono de menú/restaurante
                      color: Colors.grey[400],
                      size: 60,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Por el momento no tenemos platillos registrados para este establecimiento.',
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
          
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}