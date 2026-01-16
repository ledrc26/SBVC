import 'dart:convert';

import 'package:sbvc/core/core_exports.dart';
import 'package:http/http.dart' as http;
import 'package:sbvc/features/subscription/data/models/account_model.dart';
import 'package:url_launcher/url_launcher.dart';

class SubscriptionService 
{

  SubscriptionService();

  Future<Resource> getAccoutType(String token) async
  {
    try 
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/users/account-type');
      Map<String, String> headers = 
      {
        'Content-Type': 'application/json',
        'Authorization': token
      };  
      final response = await http.get(url, headers: headers);
      final data = json.decode(response.body);
      print('Data: $data');
      if (response.statusCode == 200 || response.statusCode == 201) 
      {
        AccountModel accountType = AccountModel.fromJson(data);
        return Success(accountType);
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      } else 
      {
        return Error(listToString(data['message']));
      }
    } catch (e) 
    {
      print('Error: $e'); 
      return Error(e.toString());
    }
  } 

  Future payWithPaypal(String token)async
  {
    try {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/paypal/create');
      final response = await http.post(url);
      final data = jsonDecode(response.body);
      if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
      if (data['status'] == 'success') {
        final String approvalUrl = data['approval_url'];
        
        if (await canLaunchUrl(Uri.parse(approvalUrl))) {
          await launchUrl(
            Uri.parse(approvalUrl),
            mode: LaunchMode.inAppBrowserView, 
            webViewConfiguration: const WebViewConfiguration(
              enableJavaScript: true,
              enableDomStorage: true,
            ),
          );
        }
      } 
    } catch (e) {
      print('Error paypal: $e');
      return Error(e.toString());
    } 
  }

  Future confirmPayment(String orderId, String token) async 
  {
    try 
    {
      Uri url = Uri.http(ApiConfig.apiProject, '/${ApiConfig.projectName}/public/api/paypal/capture');
      Map<String , String> headers = 
      {
        'Content-Type': 'application/json',
        'Authorization': token
      };
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode({'order_id': orderId}),
      );
      final data = jsonDecode(response.body);
      print('Response confirmPayment: ${data}');
      if (data['status'] == 'paid') 
      { 
        return Success(data['accountType']);
      }else if(response.statusCode == 403 || response.statusCode == 401)
      {
        return Unauthorized();
      }
    } catch (e) {
      return Error(e.toString());
    }
  }
}
