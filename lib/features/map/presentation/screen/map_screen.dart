/// Nombre de la clase            : MapScreen
/// Descripción de la clase       : Pantalla principal del mapa. Gestiona la visualización de marcadores (tiendas), geolocalización, filtros de búsqueda, promociones y paneles de detalles.
/// Fecha de creación             : 11/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 11/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        : 17/11/2025
/// Folio de mantenimiento        : 0001
/// Tipo de mantenimiento         : Mejora
/// Descripción del mantenimiento : Se le agregara una barra de búsqueda sobre el mapa junto con un boton para acceder a los filtros los cuales se desplegaran en un dialog y también se le agrera un panel deslizable que mostrara información del negocio de  comida que el usuario elija  
/// Responsable                   : Eduardo de Rosas Carlos
/// Revisor                       : Josué Sánchez Domínguez

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/core/widgets/search_bar_widget.dart';
import 'package:sbvc/features/home/home_export.dart';
import 'package:sbvc/features/map/business/blocs/filter_bloc.dart';
import 'package:sbvc/features/map/business/blocs/store_bloc.dart';
import 'package:sbvc/features/map/business/events/filter_event.dart';
import 'package:sbvc/features/map/business/events/store_event.dart';
import 'package:sbvc/features/map/business/states/filter_state.dart';
import 'package:sbvc/features/map/business/blocs/map_bloc.dart';
import 'package:sbvc/features/map/business/events/map_event.dart';
import 'package:sbvc/features/map/business/states/map_state.dart';
import 'package:sbvc/features/map/business/blocs/payment_type_bloc.dart';
import 'package:sbvc/features/map/business/events/payment_type_event.dart';
import 'package:sbvc/features/map/business/states/payment_type_state.dart';
import 'package:sbvc/features/map/business/states/store_state.dart';
import 'package:sbvc/features/map/data/models/promotion_store_model.dart';
import 'package:sbvc/features/map/data/models/store_model.dart';
import 'package:sbvc/features/map/presentation/widgets/details_store_widget.dart';
import 'package:sbvc/features/map/presentation/widgets/filter_content_widget.dart';
import 'package:sbvc/main.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  Timer? _debounce;
  bool stopPromotions = false;

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.4746,
  );

  @override
  void initState() {
    super.initState();
    print('holaaaaaaaaaaaa');
    context.read<MapBloc>().add(MapInitEvent());
    context.read<FilterBloc>().add(FilterInitEvent());
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      print('mapscreeeeeeeeeeeeeeeeeeeeeeeeeeeeen');
      context.read<MapBloc>().add(FindPosition());
      context.read<StoreBloc>().add(RestartStoreEvent());
    });
  }

  Future<void> showPromotions(
    List<PromotionStoreModel> promotions,
    String name,
    int storeId,
    List<String> idPromotions,
    String userName,
  ) async {
    if (promotions.isNotEmpty) {
      print('entro al metodo para mostrar las promociones $idPromotions');
      for (var i = 0; i < promotions.length && !stopPromotions; i++) {
        print(
          'entro al for para mostrar las promociones ${!idPromotions.contains('${promotions[i].id}')}',
        );
        if (!idPromotions.contains('${promotions[i].id}')) {
          print('promotion name ${promotions[i].heading}');
          await _showImageDialog(
            context,
            promotions[i].imageUrl,
            name,
            promotions[i].heading,
            storeId,
          );
          if (mounted) {
            context.read<FilterBloc>().add(
              SavePromotions(promotions[i].id!, userName),
            );
          }
        }
      }
    }
  }

  Set<Marker> _createMarkers(List<StoreModel> stores, int idSelected) {
    return stores.map((store) {
      final double lat = store.lat ?? 0.0;
      final double lng = store.lng ?? 0.0;
      final String id = store.id.toString();
      final bool isOpen = store.isOpen ?? false;
      return Marker(
        markerId: MarkerId(id),
        position: LatLng(lat, lng),
        icon: BitmapDescriptor.defaultMarkerWithHue(
          idSelected == store.id
              ? BitmapDescriptor.hueOrange
              : isOpen
              ? BitmapDescriptor.hueGreen
              : BitmapDescriptor.hueRed,
        ),
        onTap: () {
          context.read<StoreBloc>().add(GetStoreEvent(storeId: store.id!));
          context.read<StoreBloc>().add(ChangeDrawerPage(pageIndex: 0));
        },
      );
    }).toSet();
  }

  void checkUnauthorized(BuildContext context, Resource? response) async {
    if (response is Unauthorized) {
      await showErrorAlertWidget(context: context, message: response.message);
      if (context.mounted) {
        context.read<UserBloc>().add(Logout());
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => MyApp()),
          (route) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<PaymentTypeBloc, PaymentTypeState>(
        listener: (context, state) {
          checkUnauthorized(context, state.response);
          Resource? response = state.response;
          if (response is Success) {
            if (state.typeAccount == 'basic') {
              _showErrorDialog(context);
            } else {
              _showFilters(context);
            }
          }
        },
        child: BlocListener<FilterBloc, FilterState>(
          listener: (context, state) async {
            checkUnauthorized(context, state.response);
            bool showedPromotions = false;
            if (state.userName != null) {
              context.read<FilterBloc>().add(ReadPromotions(state.userName!));
            }
            if (state.idPromotions != null) {
              for (var store in state.stores) {
                if (store.promotionStoreModel != null &&
                    store.promotionStoreModel!.isNotEmpty) {
                  showedPromotions = true;
                  await showPromotions(
                    store.promotionStoreModel!,
                    store.name ?? '',
                    store.id!,
                    state.idPromotions!,
                    state.userName!,
                  );
                }
                if (stopPromotions) {
                  break;
                }
              }
            }
            if (showedPromotions) {
              setState(() {
                stopPromotions = true;
              });
            }
          },
          child: BlocListener<StoreBloc, StoreState>(
            listener: (context, state) {
              checkUnauthorized(context, state.storeResource);
            },
            child: Stack(
              children: [
                BlocBuilder<MapBloc, MapState>(
                  builder: (context, state) {
                    return BlocBuilder<StoreBloc, StoreState>(
                      builder: (context, stateStore) {
                        return BlocBuilder<FilterBloc, FilterState>(
                          builder: (context, stateFilter) {
                            int? selectedStoreId = -1;
                            final Resource? responseStore =
                                stateStore.storeResource;
                            if (responseStore is Success) {
                              selectedStoreId =
                                  (responseStore.data as StoreModel).id;
                            }
                            final Set<Marker> markers = _createMarkers(
                              stateFilter.stores,
                              selectedStoreId!,
                            );
                            return Stack(
                              children: [
                                GoogleMap(
                                  mapType: MapType.normal,
                                  initialCameraPosition: _kGooglePlex,
                                  myLocationEnabled: state.isLocationEnabled,
                                  myLocationButtonEnabled: false,
                                  markers: markers,
                                  onMapCreated:
                                      (GoogleMapController controller) {
                                        if (state.controller != null &&
                                            !state.controller!.isCompleted) {
                                          state.controller!.complete(
                                            controller,
                                          );
                                        }
                                        if (stateFilter.controller != null &&
                                            !stateFilter
                                                .controller!
                                                .isCompleted) {
                                          stateFilter.controller!.complete(
                                            controller,
                                          );
                                        }
                                      },
                                  onTap: (LatLng position) {
                                    context.read<StoreBloc>().add(
                                      RestartStoreEvent(),
                                    );
                                  },
                                  onCameraIdle: () {
                                    print(
                                      'pintar el withpromotions: ${state.withPromotions}',
                                    );
                                    if (state.initialCharge) {
                                      context.read<FilterBloc>().add(
                                        SearchStores(state.withPromotions),
                                      );
                                      context.read<MapBloc>().add(
                                        RestartInitialChargeEvent(),
                                      );
                                      context.read<MapBloc>().add(
                                        WithPromotionsChangeEvent(),
                                      );
                                    }
                                    context.read<FilterBloc>().add(
                                      IsActiveButtonChanged(),
                                    );
                                  },
                                ),
                                _searchBar(context),
                                if (stateFilter.isActiveButton)
                                  Positioned(
                                    top: 110,
                                    left: 0,
                                    right: 0,
                                    child: Center(
                                      child: ElevatedButton.icon(
                                        onPressed: () {
                                          context.read<FilterBloc>().add(
                                            SearchStores(false),
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.white,
                                          foregroundColor: Colors.black87,
                                          elevation: 4,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              20.0,
                                            ),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16.0,
                                            vertical: 10.0,
                                          ),
                                        ),
                                        icon: const Icon(
                                          Icons.refresh,
                                          size: 18,
                                        ),
                                        label: const Text(
                                          'Buscar en esta área',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                BlocBuilder<StoreBloc, StoreState>(
                                  builder: (context, stateStore2) {
                                    double bottomMargin = 100.0;
                                    if (stateStore2.storeResource != null) {
                                      bottomMargin =
                                          MediaQuery.of(context).size.height *
                                          0.21;
                                    }

                                    return AnimatedPositioned(
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      right: 10,
                                      bottom: bottomMargin,
                                      child: SizedBox(
                                        width: 56,
                                        height: 56,
                                        child: FloatingActionButton(
                                          mini: false,
                                          backgroundColor: Colors.white,
                                          onPressed: () {
                                            context.read<MapBloc>().add(
                                              CenterOnUserEvent(),
                                            );
                                          },
                                          child: Icon(
                                            state.isLocationEnabled
                                                ? Icons.my_location
                                                : Icons.location_disabled,
                                            color: state.isLocationEnabled
                                                ? Colors.blue
                                                : Colors.grey,
                                            size: 30,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                BlocBuilder<StoreBloc, StoreState>(
                                  builder: (context, stateStore) {
                                    if (stateStore.storeResource != null) {
                                      Resource? resource =
                                          stateStore.storeResource;
                                      return _infoStore(resource);
                                    }
                                    return const SizedBox.shrink();
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
                    );
                  },
                ),
                BlocBuilder<PaymentTypeBloc, PaymentTypeState>(
                  builder: (context, state) {
                    if (state.response is Loading) {
                      return AbsorbPointer(
                        child: Container(
                          color: Colors.black.withAlpha(123),
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _searchBar(BuildContext context) {
    return Positioned(
      top: 10,
      left: 15,
      right: 15,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: Row(
            children: [
              Expanded(
                child: SearchBarWidget(
                  margin: EdgeInsets.only(left: 10),
                  text: 'Buscar',
                  icon: Icons.search,
                  onChanged: (text) {
                    context.read<FilterBloc>().add(SearchChanged(search: text));
                    if (_debounce?.isActive ?? false) _debounce!.cancel();
                    _debounce = Timer(const Duration(milliseconds: 500), () {
                      context.read<FilterBloc>().add(SearchStores(false));
                    });
                  },
                ),
              ),
              IconButton(
                iconSize: 30,
                onPressed: () {
                  context.read<PaymentTypeBloc>().add(PaymentTypeInitEvent());
                },
                icon: Icon(Icons.filter_alt_outlined),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFilters(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Stack(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Navigator.of(context).pop(),
            child: const SizedBox.expand(),
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.8,
            minChildSize: 0.7,
            maxChildSize: 0.8,
            builder: (context, scrollController) => Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withAlpha(77),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Filtros de Búsqueda',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF272800),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.grey),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                    Expanded(
                      child: BlocBuilder<FilterBloc, FilterState>(
                        builder: (context, state) {
                          return FilterContentWidget(
                            state: state,
                            scrollController: scrollController,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoStore(Resource? resource) {
    return DraggableScrollableSheet(
      initialChildSize: 0.22,
      minChildSize: 0.22,
      maxChildSize: 0.99,
      snap: true,
      snapSizes: const [0.22, 0.5, 0.99],
      builder: (BuildContext context, ScrollController scrollController) {
        return Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(52),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: SafeArea(
            child: Stack(
              children: [
                if (resource is Loading)
                  ListView(
                    controller: scrollController,
                    children: [
                      SizedBox(height: 50),
                      Center(child: CircularProgressIndicator()),
                    ],
                  )
                else if (resource is Success)
                  DetailsStoreWidget(
                    scrollController: scrollController,
                    store: resource.data,
                  ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(
                    child: Container(
                      height: 30,
                      color: Colors.white,
                      child: Center(
                        child: Container(
                          margin: const EdgeInsets.only(top: 10, bottom: 10),
                          width: 40,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future _showImageDialog(
    BuildContext context,
    String? imageUrl,
    String? storeName,
    String? namePromotion,
    int storeId,
  ) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withAlpha(230),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.zero,
          child: Stack(
            children: [
              SafeArea(
                child: Column(
                  children: [
                    const SizedBox(height: 50),

                    Text(
                      storeName ?? 'Sin nombre',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10),
                    Text(
                      namePromotion ?? 'Sin nombre',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 20),
                    Expanded(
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
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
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

                    const SizedBox(height: 20),

                    GestureDetector(
                      onTap: () {
                        context.read<StoreBloc>().add(
                          GetStoreEvent(storeId: storeId),
                        );
                        context.read<StoreBloc>().add(
                          ChangeDrawerPage(pageIndex: 2),
                        );
                        setState(() {
                          stopPromotions = true;
                        });
                        Navigator.of(context).pop();
                      },
                      child: const Padding(
                        padding: EdgeInsets.only(bottom: 30),
                        child: Text(
                          'Ver más',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 15,
                right: 20,
                child: CircleAvatar(
                  backgroundColor: Colors.black.withAlpha(128),
                  radius: 20,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showErrorDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withAlpha(153),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 30),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 30, 24, 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Título
                    const Text(
                      "¡Filtros avanzados!",
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Puedes personalizar tu búsqueda utilizando nuestro filtros avanzados.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                    const SizedBox(height: 25),
                    _buildErrorItem(
                      "- Filtra por pomedio de estrellas otorgado por otros usuarios.",
                    ),
                    const SizedBox(height: 8),
                    _buildErrorItem(
                      "- Elige entre establecimientos formales, informales o ambos.",
                    ),
                    const SizedBox(height: 8),
                    _buildErrorItem(
                      "- Encuentra lugares que acepten tu foma de pago preferida.",
                    ),
                    const SizedBox(height: 8),
                    _buildErrorItem(
                      "- Filtra segun la disponibilidad de factura legal.",
                    ),
                    const SizedBox(height: 8),
                    _buildErrorItem(
                      "- Filtra para obtener solo los lugares que estan abiertos en este momento.",
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: DefaultButtonWidget(
                        text: 'Subcribete a premium',
                        color: Colors.green,
                        onPressed: () {
                          context.read<HomeBloc>().add(ChangeDrawerPageHome(pageIndex: 1));
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                top: 12,
                right: 15,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(
                    Icons.close,
                    color: Colors.black87,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildErrorItem(String text) {
    return Row(
      children: [
        const Icon(Icons.check_circle, color: Colors.green, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.black, fontSize: 16),
          ),
        ),
      ],
    );
  }
}
