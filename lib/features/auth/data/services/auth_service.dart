/// Nombre de la clase            : AuthService
/// Descripción de la clase       : Servicio encargado de realizar las peticiones HTTP a la API REST para los flujos de autenticación (Login, Registro, Password).
/// Fecha de creación             : 04/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 04/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sbvc/core/core_exports.dart';

class AuthService 
{
  Map<String, String> get _headers => {
    'Content-Type': 'application/json'
  };

  Future<Resource> login(String email, String password) async
  {
    try 
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/auth/login');
      
      String body = json.encode(
      {
        'email': email,
        'password': password
      });

      final response = await http.post(url, headers: _headers, body: body);
      final data = json.decode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201)
      {
        String token = data['token'];
        return Success<String>(token);
      }
      else
      {
        return Error(listToString(data['message']));
      }
    } 
    catch (e) 
    {
      return Error(e.toString());
    }
  }

  Future<Resource> register(UserModel user) async
  {
    try 
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/auth/register');
      
      String body = json.encode(user.toJson()); 
      
      final response = await http.post(url, headers: _headers, body: body);
      final data = json.decode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201)
      {
        return Success<String>(listToString(data['message']));
      }
      else
      {
        return Error(listToString(data['message']));
      }
    } 
    catch (e) 
    {
      return Error(e.toString());
    }
  }

  Future<Resource> recoverPass(String email) async
  {
    try 
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/forgot-password');
      
      String body = json.encode(
      {
        'email': email
      });

      final response = await http.post(url, headers: _headers, body: body);
      final data = json.decode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201)
      {
        return Success(data); 
      }
      else
      {
        return Error(listToString(data['message']));
      }
    } 
    catch (e) 
    {
      return Error(e.toString());
    }
  }

  Future<Resource> resetPass(String token, String code, String newPassword) async
  {
    try 
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/reset-password');
      
      String body = json.encode(
      {
        'flow_token': token,
        'code': code,
        'new_password': newPassword
      });

      final response = await http.post(url, headers: _headers, body: body);
      final data = json.decode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201)
      {
        return Success<String>(listToString(data['message']));
      }
      else
      {
        return Error(listToString(data['message']));
      }
    } 
    catch (e) 
    {
      return Error(e.toString());
    }
  }
}