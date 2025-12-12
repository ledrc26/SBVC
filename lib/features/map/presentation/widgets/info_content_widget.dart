/// Nombre de la clase            : InfoContentWidget
/// Descripción de la clase       : Widget de entrada de texto personalizado. Incluye lógica de validación manual y diseño estandarizado según manual.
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
import 'package:sbvc/features/map/business/blocs/map_bloc.dart';
import 'package:sbvc/features/map/business/blocs/store_bloc.dart';
import 'package:sbvc/features/map/business/events/store_event.dart';
import 'package:sbvc/features/map/business/states/store_state.dart';
import 'package:sbvc/features/map/data/models/info_store_model.dart';
import 'package:url_launcher/url_launcher.dart';

class InfoContentWidget extends StatefulWidget {
  final int id;
  const InfoContentWidget({super.key, required this.id});

  @override
  State<InfoContentWidget> createState() => _InfoContentWidgetState();
}

class _InfoContentWidgetState extends State<InfoContentWidget> {

  @override
  void initState() 
  {
    final mapState = context.read<MapBloc>().state;
    double? lat;
    double? lng;
    if (mapState.position != null) {
      lat = mapState.position!.latitude;
      lng = mapState.position!.longitude;
    }
    context.read<StoreBloc>().add(GetInfoStoreEvent(storeId: widget.id, userLat: lat, userLng: lng));
    super.initState();

  }

  void _vote(bool exists) {
    final mapState = context.read<MapBloc>().state;
    double? lat;
    double? lng;
    if (mapState.position != null) {
      lat = mapState.position!.latitude;
      lng = mapState.position!.longitude;
    }

    context.read<StoreBloc>().add(VerifyStoreEvent(
      storeId: widget.id, 
      exists: exists,
      userLat: lat,
      userLng: lng
    ));
  }

  @override
  Widget build(BuildContext context) { 
    
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Colors.grey,
            width: 1.5,
            style: BorderStyle.solid,
          ),
        ),
      ),
      padding: EdgeInsets.only(top: 20),
      child: BlocBuilder<StoreBloc, StoreState>(
        builder: (context, state) 
        {
          final response = state.infoStoreResource;
          if (response is Success)
          {
            InfoStoreModel store = response.data;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 200,
                  margin: EdgeInsets.only(bottom: 15),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: (store.imageUrl != null && store.imageUrl!.isNotEmpty)
                        ? Image.network(
                            store.imageUrl!,
                            fit: BoxFit.cover,
                            loadingBuilder:
                                (
                                  BuildContext context,
                                  Widget child,
                                  ImageChunkEvent? loadingProgress,
                                ) {
                                  if (loadingProgress == null) return child;
                                  return Center(
                                    child: CircularProgressIndicator(
                                      value:
                                          loadingProgress.expectedTotalBytes !=
                                              null
                                          ? loadingProgress
                                                    .cumulativeBytesLoaded /
                                                loadingProgress
                                                    .expectedTotalBytes!
                                          : null,
                                    ),
                                  );
                                },
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                'assets/fachada-do-restaurante.jpg',
                                fit: BoxFit.cover,
                              );
                            },
                          )
                        : Image.asset(
                            'assets/fachada-do-restaurante.jpg',
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                Text(
                  'Dirección:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 2),
                Text(store.address ?? 'Sin direccion', style: TextStyle(fontSize: 14)),
                SizedBox(height: 15),
                Text(
                  'Teléfono:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 2),
                Text(store.phone ?? '', style: TextStyle(fontSize: 14)),
                SizedBox(height: 15),
                Text(
                  'Modos de envío:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 7),
                store.shippingMethods.isEmpty?
                Text('No se cuenta con envio a domicilio', style: TextStyle(fontSize: 14)):
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: store.shippingMethods.map((method) {
                    bool hasLink =
                        method.link != null &&
                        method.link!.toString().trim().isNotEmpty;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0),
                      child: InkWell(
                        onTap: hasLink
                            ? () async {
                                final Uri url = Uri.parse(method.link!);
                                if (!await launchUrl(
                                  url,
                                  mode: LaunchMode.externalApplication,
                                )) {
                                  debugPrint(
                                    'No se pudo abrir el link: ${method.link}',
                                  );
                                }
                              }
                            : null,
                        child: Container(
                          width: 85,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.grey.withAlpha(40),
                            borderRadius: const BorderRadius.all(
                              Radius.circular(6),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              method.type,
                              style: TextStyle(
                                fontSize: 14,
                                color: hasLink ? Color(0xff0c0f6a) : Colors.black,
                                decoration: hasLink
                                    ? TextDecoration.underline
                                    : TextDecoration.none,
                                decorationColor: Color(0xff0c0f6a),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                Text(
                  'Tipo de negocio:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 2),
                Text(store.businessType ?? '', style: TextStyle(fontSize: 14)),
                SizedBox(height: 15),
                Text(
                  'Genera facturación:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 2),
                Text(
                  (store.invoicing ?? false) ? 'Sí' : 'No',
                  style: TextStyle(fontSize: 14),
                ),
                SizedBox(height: 15),
                Text(
                  'Horario semanal:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 7),
                store.weeklySchedule.isEmpty?
                Text('Horarios no proporcionados', style: TextStyle(fontSize: 14)):
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: store.weeklySchedule
                      .map(
                        (today) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              SizedBox(
                                width: 80,
                                height: 20,
                                child: Text(
                                  '${today.day}: ',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              Text(
                                '${today.openingTime} - ${today.closingTime}',
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
                SizedBox(height: 15),
                Text(
                  'Métodos de pago:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 7),
                store.paymentMethods.isEmpty?
                Text('Metodos de pago no proporcionados', style: TextStyle(fontSize: 14)):
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: store.paymentMethods
                      .map(
                        (method) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2.0),
                          child: Text(
                            '- $method',
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      )
                      .toList(),
                ),
                if (store.businessType == 'informal') ...[
                   Divider(),
                   Text(
                     'Grado de Confianza:',
                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                   ),
                   SizedBox(height: 5),
                   Row(
                     children: List.generate(5, (index) {
                       return Icon(
                         index < (store.confidenceLevel ?? 0) ? Icons.verified : Icons.verified_outlined,
                         color: index < (store.confidenceLevel ?? 0) ? Colors.blue : Colors.grey,
                         size: 24,
                       );
                     }),
                   ),
                   SizedBox(height: 5),
                   Text(
                     'Nivel: ${store.confidenceLevel}/5',
                     style: TextStyle(color: Colors.grey[600], fontSize: 12),
                   ),
                   if (store.canVote == true) ...[
                      SizedBox(height: 15),
                      Text(
                        '¿Te encuentras cerca de aquí? Ayuda a la comunidad',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Confirma si este negocio sigue existiendo o no.',
                        style: TextStyle(fontSize: 14),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () => _vote(true),
                            icon: Icon(Icons.check, color: Colors.white),
                            label: Text('Existe'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                            ),
                          ),
                          ElevatedButton.icon(
                            onPressed: () => _vote(false),
                            icon: Icon(Icons.close, color: Colors.white),
                            label: Text('No existe'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      )
                   ]
                ],
                SizedBox(height: 30),
              ],
            );
          }else if(response is Error)
          {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min, 
                  children: [
                    Icon(
                      Icons.info_outline, 
                      color: Colors.red,
                      size: 60,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'La información de este negocio no está disponible por el momento.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}
