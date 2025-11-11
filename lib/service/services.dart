import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;

class ApiServices{

 static final dio = Dio();

  static Future searchUser(userName) async {
    Response response;
    response = await dio.get('https://api.github.com/users/$userName');

   print(response.statusCode);
   if(response.statusCode == 200){
     print(response.data);
     return response.data;
   }else{
     Get.snackbar('Error', 'Error message');
   }
  }
}