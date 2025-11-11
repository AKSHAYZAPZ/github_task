import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:github_task/screens/search_screen/user_model.dart';
import 'package:github_task/screens/user_screen/user_screen.dart';
import 'package:github_task/service/services.dart';

class SearchScreenController extends GetxController{

  TextEditingController searchController = TextEditingController();
  UserModel? userModel;
  RxBool isLoading = false.obs;

 Future searchUser()async{
   isLoading.value =true;
   var data =await ApiServices.searchUser(searchController.text);
   if(data != null){
     userModel = UserModel.fromJson(data);
     isLoading.value =false;
     Get.to(UserScreen(userModel: userModel!));
   }else{
     isLoading.value =false;
     Get.snackbar('Error', 'cant fetch data');
   }
  }

}