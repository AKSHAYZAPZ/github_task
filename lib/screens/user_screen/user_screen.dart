import 'package:flutter/material.dart';
import 'package:github_task/screens/search_screen/user_model.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key, required this.userModel});

  final UserModel userModel;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(userModel.avatarUrl),
              ),
              Row(
                children: [
                  Text('name:'),
                  SizedBox(
                    width: 15,
                  ),
                  Text(userModel.name)
                ],
              ),
              SizedBox(
                height: 8,
              ),
              Row(
                children: [
                  Text('bio:'),
                  SizedBox(
                    width: 15,
                  ),
                  Text(userModel.bio)
                ],
              ),
              SizedBox(
                height: 8,
              ),
              Row(
                children: [
                  Text('repositories:'),
                  SizedBox(
                    width: 15,
                  ),
                  Text(userModel.publicRepos.toString())
                ],
              )
            ],
          ),
        ),
      ),
    );

  }
}
