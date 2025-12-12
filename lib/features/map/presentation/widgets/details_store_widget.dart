/// Nombre de la clase            : DetailsStoreWidget
/// Descripción de la clase       : Widget para mostrar los detalles de una tienda.
/// Fecha de creación             : 01/12/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 01/12/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        : 08/12/2025
/// Folio de mantenimiento        : 0005
/// Tipo de mantenimiento         : Mejora
/// Descripción del mantenimiento : Se agregó la funcionalidad para cambiar entre las diferentes secciones de detalles de la tienda (Información, Menú, Promociones, Opiniones).
/// Responsable                   : Eduardo de Rosas Carlos
/// Revisor                       : Josué Sánchez Domínguez

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/features/map/business/blocs/store_bloc.dart';
import 'package:sbvc/features/map/business/events/store_event.dart';
import 'package:sbvc/features/map/business/states/store_state.dart';
import 'package:sbvc/features/map/data/models/store_model.dart';
import 'package:sbvc/features/map/presentation/widgets/info_content_widget.dart';
import 'package:sbvc/features/map/presentation/widgets/menu_content_widget.dart';
import 'package:sbvc/features/map/presentation/widgets/promotions_content_widget.dart';
import 'package:sbvc/features/map/presentation/widgets/reviews_content_widget.dart';

class DetailsStoreWidget extends StatefulWidget {
  final ScrollController scrollController;
  final StoreModel store;

  const DetailsStoreWidget({
    super.key,
    required this.scrollController,
    required this.store,
  });

  @override
  State<DetailsStoreWidget> createState() => _DetailsStoreWidgetState();
}

class _DetailsStoreWidgetState extends State<DetailsStoreWidget> {
  final List<String> categories = [
    "Información",
    "Menú",
    "Promociones",
    "Opiniones",
  ];

  @override
  Widget build(BuildContext context) {
    List<Widget> infoContentOption = <Widget>[
      InfoContentWidget(id: widget.store.id ?? 0),
      MenuContentWidget(id: widget.store.id ?? 0),
      PromotionsContentWidget(id: widget.store.id ?? 0),
      ReviewsContentWidget(storeId: widget.store.id ?? 0),
    ];

    return BlocBuilder<StoreBloc, StoreState>(
      builder: (context, state) {
        return ListView(
          controller: widget.scrollController,
          padding: EdgeInsets.only(top: 30, left: 10, right: 10),
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.20 - 50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.store.name ?? '',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                  Row(
                    children: [
                      Icon(Icons.star, size: 20, color: Colors.amber),
                      SizedBox(width: 5),
                      Text(
                        widget.store.rating.toString(),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        width: 85,
                        height: 30,
                        decoration: BoxDecoration(
                          color: (widget.store.isOpen ?? false)
                              ? Colors.green.withAlpha(40)
                              : Colors.red.withAlpha(40),
                          borderRadius: const BorderRadius.all(
                            Radius.circular(6),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            (widget.store.isOpen ?? false)
                                ? 'Abierto'
                                : 'Cerrado',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: (widget.store.isOpen ?? false)
                                  ? Colors.green
                                  : Colors.red,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 15),
                      widget.store.todayModel != null?
                        Text(
                          '${widget.store.todayModel!.day}: ${widget.store.todayModel!.openingTime} - ${widget.store.todayModel!.closingTime}',
                        ):
                        Text('Hoy no abre'),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: 4,
                separatorBuilder: (_, __) => const SizedBox(width: 24),
                itemBuilder: (context, index) {
                  final bool isSelected = index == state.selectedIndex;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        context.read<StoreBloc>().add(ChangeDrawerPage(pageIndex: index));
                      });
                    },
                    child: IntrinsicWidth(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: Center(
                              child: Text(
                                categories[index],
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.black
                                      : Colors.grey[400],
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ),
                          AnimatedContainer(
                            duration: Duration(milliseconds: 300),
                            height: 3,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.black
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            infoContentOption[state.selectedIndex],
          ],
        );
      },
    );
  }
}
