import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:sbvc/core/core_exports.dart';
import 'dart:io';
import 'package:http_parser/http_parser.dart';

class ProfileService 
{

  Future<String> token;

  ProfileService(this.token);

  Future<Resource> updateImage(int id, File image) async
  {
    try 
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/users/upload/$id');
      final request = http.MultipartRequest('POST', url); 
      request.fields['_method'] = 'PUT';
      request.headers['Authorization'] = await token;
      request.files.add(http.MultipartFile(
        'image',
        http.ByteStream(image.openRead().cast()),
        await image.length(),
        filename: basename(image.path),
        contentType: MediaType('image', 'jpg')  
      ));
      final response = await request.send();
      final data = json.decode(await response.stream.transform(utf8.decoder).first);
      if (response.statusCode == 200 || response.statusCode == 201) 
      {
        UserModel userResponse = UserModel.fromJson(data);  
        return Success(userResponse);
      }else
      {
        return Error(listToString(data['message']));
      }
    } catch (e) 
    {
      return Error(e.toString());
    }
  }
}