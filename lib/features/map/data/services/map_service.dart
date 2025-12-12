/// Nombre de la clase            : MapService
/// Descripción de la clase       : Servicio encargado de la gestión de estado del Mapa. Maneja la interacción entre los eventos de la UI y los casos de uso de geolocator
/// Fecha de creación             : 17/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 17/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        : 18/11/2025
/// Folio de mantenimiento        : 0002
/// Tipo de mantenimiento         : Corrección
/// Descripción del mantenimiento : Se agregaran funciones para poder aplicar la búsqueda atravez de la barra de búsqueda y los filtros además se agregara algunas funciónes para acceder al edpoint de la información de un negocio de comida 
/// Responsable                   : Eduardo de Rosas Carlos
/// Revisor                       : Josué Sánchez Domínguez

import 'dart:convert';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:http/http.dart' as http;
import 'package:sbvc/features/map/data/models/info_store_model.dart';
import 'package:sbvc/features/map/data/models/menu_store_model.dart';
import 'package:sbvc/features/map/data/models/promotion_store_model.dart';
import 'package:sbvc/features/map/data/models/reviews_store_model.dart';
import 'package:sbvc/features/map/data/models/store_model.dart';

class MapService 
{
  Future<Resource> loadPaymentTypes(String token) async
  {
    try
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/filter/payment-type');

      Map<String, String> headers = {'Content-Type': 'application/json', 'Authorization': token,};

      final response = await http.get(url, headers: headers);
      final data = jsonDecode(response.body);
      
      if(response.statusCode == 200  || response.statusCode == 201)
      {
        if (data is Map)
        {
          return Success(data);
        }
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
      return Error(listToString(data['menssage']));
    }catch(e)
    {
      return Error(e.toString());
    }
  }

  Future<Resource> searchStores(
    LatLngBounds bounds, 
    String? searchTerm, 
    double grade, 
    String businessType, 
    bool billing, 
    bool openNow, 
    String? paymentMethod, 
    String token, 
    bool withPromotions
  )async
  {
    try
    {
      Map<String, String> queryParams = {
        'south_west_latitude': bounds.southwest.latitude.toString(),
        'south_west_longitude': bounds.southwest.longitude.toString(),
        'north_east_latitude': bounds.northeast.latitude.toString(),
        'north_east_longitude': bounds.northeast.longitude.toString(),
        'business_type': businessType,
        'billing': billing.toString(),
        'isOpen': openNow.toString(),
        'payment_method': paymentMethod ?? 'todos',
        "search": searchTerm ?? '',
        "grade": grade.toString(),
        "with_promotions": withPromotions.toString()
      };

      Uri url = Uri.http(
        ApiConfig.apiProject, 
        '/${ApiConfig.projectName}/public/api/stores/map-area', 
        queryParams,
      );

      Map<String, String> headers = {'Content-Type': 'application/json', 'Authorization': token,};

      final response = await http.get(url, headers: headers);

      final data = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201)
      {
        return Success(data);
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
      return Error(data['message']);
    }catch(e)
    {
      return Error(e.toString());
    }
  }

  Future<Resource> getStore(int storeId, String token) async
  {
    try
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/stores/$storeId');

      Map<String, String> headers = {'Content-Type': 'application/json', 'Authorization': token,};

      final response = await http.get(url, headers: headers);
      final data = jsonDecode(response.body);
      if(response.statusCode == 200  || response.statusCode == 201)
      {
        return Success(StoreModel.fromJson(data));
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
      return Error(listToString(data['menssage']));
    }catch(e)
    {
      return Error(e.toString());
    }
  }

  Future<Resource> getStoreDetails(int storeId, String token, {double? lat, double? lng}) async
  {
    try
    {
      Map<String, String> queryParams = {};
      if(lat != null && lng != null)
      {
         queryParams = {'user_lat': lat.toString(), 'user_lng': lng.toString()};
      }
      Uri url = Uri.http(
        ApiConfig.apiProject, 
        '/${ApiConfig.projectName}/public/api/stores/$storeId/details', 
        queryParams
      );
      Map<String, String> headers = {'Content-Type': 'application/json', 'Authorization': token};

      final response = await http.get(url, headers: headers);
      final data = jsonDecode(response.body);
      if(response.statusCode == 200  || response.statusCode == 201)
      {
        return Success(InfoStoreModel.fromJson(data));
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
      return Error(listToString(data['menssage']));
    }catch(e)
    {
      return Error(e.toString());
    }
  }

  Future<Resource> getMenuStore(int storeId, String token) async
  {
    try
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/stores/$storeId/menu');

      Map<String, String> headers = {'Content-Type': 'application/json', 'Authorization': token};

      final response = await http.get(url, headers: headers);
      final data = jsonDecode(response.body);
      if(response.statusCode == 200  || response.statusCode == 201)
      {
        List<MenuStoreModel> menu = [];
        menu = (data as List).map((item) => MenuStoreModel.fromJson(item)).toList();
        return Success(menu);
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
      return Error(listToString(data['menssage']));
    }catch(e)
    {
      return Error(e.toString());
    }
  }

  Future<Resource> verifyStore(int storeId, bool exists, String token) async
  {
    try {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/stores/$storeId/verify');
      
      Map<String, String> headers = {'Content-Type': 'application/json', 'Authorization': token};
      
      final body = jsonEncode({'exists': exists});

      final response = await http.post(
        url, 
        headers: headers, 
        body: body
      );
      final data = jsonDecode(response.body);

      if(response.statusCode == 200 || response.statusCode == 201) 
      {
        return Success(data);
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
      return Error(data['message'] ?? 'Error al votar');
    } catch(e) {
      return Error(e.toString());
    }
  }

  Future<Resource> getPromotionStore(int storeId, String token) async
  {
    try
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/stores/$storeId/promotions');

      Map<String, String> headers = {'Content-Type': 'application/json', 'Authorization': token};

      final response = await http.get(url, headers: headers);
      final data = jsonDecode(response.body);
      if(response.statusCode == 200  || response.statusCode == 201)
      {
        List<PromotionStoreModel> promotions = [];
        promotions = (data as List).map((item) => PromotionStoreModel.fromJson(item)).toList();
        return Success(promotions);
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
      return Error(listToString(data['menssage']));
    }catch(e)
    {
      return Error(e.toString());
    }
  }

  Future<Resource> getReviewsStore(int storeId, String token) async
  {
    try
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/stores/$storeId/reviews');

      Map<String, String> headers = 
      {
        'Content-Type': 'application/json',
        'Authorization': token,
      };

      final response = await http.get(url, headers: headers);
      final data = jsonDecode(response.body);
      if(response.statusCode == 200  || response.statusCode == 201)
      {
        
        return Success(ReviewsStoreModel.fromJson(data));
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
      return Error(listToString(data['menssage']));
    }catch(e)
    {
      return Error(e.toString());
    }
  }

  Future<Resource> submitReviewStore(int storeId, String comment, int rating, String token) async
  {
    try
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/stores/$storeId/scores');

      Map<String, String> headers = {'Content-Type': 'application/json', 'Authorization': token};

      Map<String, dynamic> body = {'comment': comment, 'score': rating};

      final response = await http.post(
        url, 
        headers: headers, 
        body: jsonEncode(body)
      );
      final data = jsonDecode(response.body);
      if(response.statusCode == 200  || response.statusCode == 201)
      {
        return Success(data);
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
      return Error(listToString(data['menssage']));
    }catch(e)
    {
      return Error(e.toString());
    }
  }

  Future<Resource> deleteReviewStore(int storeId, String token) async
  {
    try
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/stores/$storeId/scores');

      Map<String, String> headers = 
      {
        'Content-Type': 'application/json',
        'Authorization': token,
      };

      final response = await http.delete(url, headers: headers);
      final data = jsonDecode(response.body);
      if(response.statusCode == 200  || response.statusCode == 201)
      {
        return Success(data);
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
      return Error(listToString(data['menssage']));
    }catch(e)
    {
      return Error(e.toString());
    }
  }

  Future<Resource> updateReviewStore(
    int storeId, 
    String comment, 
    int rating, 
    String token
  ) async
  {
    try
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/stores/$storeId/scores');

      Map<String, String> headers = {'Content-Type': 'application/json', 'Authorization': token};

      Map<String, dynamic> body = {'comment': comment, 'score': rating};

      final response = await http.put(
        url, 
        headers: headers, 
        body: jsonEncode(body)
      );
      final data = jsonDecode(response.body);
      if(response.statusCode == 200  || response.statusCode == 201)
      {
        return Success(data);
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
      return Error(listToString(data['menssage']));
    }catch(e)
    {
      return Error(e.toString());
    }
  }
}