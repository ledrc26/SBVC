/// Nombre de la clase            : GeolocatorImplementRepository
/// Descripción de la clase       : Implementación concreta del repositorio de geolocator. Coordina las llamadas entre la fuente de datos local (GPS).
/// Fecha de creación             : 12/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 12/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:geolocator/geolocator.dart';
import 'package:sbvc/features/map/data/repositories/geolocator_repository.dart';
import 'package:location/location.dart' as loc;

class GeolocatorImplementRepository implements GeolocatorRepository
{
  bool _isCheckingPosition = false;

  @override
  Future findPosition() async {
    if (_isCheckingPosition) {
      print('BLOQUEADO: Se intentó llamar a findPosition mientras ya estaba corriendo.');
      return null;
    }

    _isCheckingPosition = true;

    try {
      print('--- INICIO findPosition ---');
      
      loc.Location location = loc.Location();
      bool serviceEnable;
      LocationPermission permission;
      serviceEnable = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnable) {
        print('GPS apagado. Solicitando activación...');
        serviceEnable = await location.requestService();
        
        if (!serviceEnable) {
          print('Usuario rechazó activar GPS. Cancelando.');
          return null; 
        }
      }
      permission = await Geolocator.checkPermission();
      
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          print('Permiso denegado.');
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        print('Permiso denegado permanentemente.');
        await Geolocator.openAppSettings();
        return null;
      }
      return await Geolocator.getCurrentPosition();

    } catch (e) {
      print('Error al obtener ubicación: $e');
      return null;
    } finally {
      print('--- FIN findPosition (Liberando semáforo) ---');
      _isCheckingPosition = false;
    }
  }
  
}