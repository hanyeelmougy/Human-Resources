import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'CustmTextFoemFiald.dart';
import 'gen/assets.gen.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 128,
            width: 200,
            child: Assets.images.logo.image(
              width: 150,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 50),

          Container(
            child: Column(
              children: [
                CustomTextFormField(hintText: 'Email/UserName'),

                CustomTextFormField(hintText: 'Password'),
              ],
            ),
          ),
          SizedBox(height: 15),
          Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text(
                "Login",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
            height: 50,
            width: 150,
          ),
        ],
      ),
    );
  }
}
