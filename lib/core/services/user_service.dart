import 'dart:convert';

import 'package:sbvc/core/core_exports.dart';
import 'package:http/http.dart' as http;
import 'package:sbvc/core/models/user_model.dart';

class UserService 
{
  Future<String> token;
  UserService(this.token);

  Future<Resource> getUser()async
  {
    try
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/me');

      Map<String, String> headers = 
      {
        'Content-Type': 'application/json',
        'Authorization': await token,
      };

      final response = await http.get(url, headers: headers);
      final data = jsonDecode(response.body);
      
      if(response.statusCode == 200  || response.statusCode == 201)
      {
        return Success(UserModel.fromJson(data));
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
      return Error(listToString(data['menssage']));
    }catch(e)
    {
      print('Error: $e');
      return Error(e.toString());
    }
  }
}