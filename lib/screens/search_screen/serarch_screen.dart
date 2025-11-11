import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:github_task/screens/search_screen/search_controller.dart';

class SearchScreen extends StatelessWidget {
   SearchScreen({super.key});

   SearchScreenController searchScreenController = Get.put(SearchScreenController());
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Obx(
       () {
        return Scaffold(
          body: Padding(
            padding: EdgeInsets.all(12.0),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextField(
                    controller: searchScreenController.searchController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hint: Text('Search User'),
                    ),
                  ),
                  SizedBox(
                    height: size.height*0.01,
                  ),
                  searchScreenController.isLoading.value ?
                      Center(child: CircularProgressIndicator()):
                  ElevatedButton(onPressed: () {
        searchScreenController.searchUser();
                  }, child: Text('Search User'))
                ],
              ),
            ),
          ),
        );
      }
    );
  }
}
