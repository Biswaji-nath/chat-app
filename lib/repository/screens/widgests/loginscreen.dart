import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:messenger/domain/constant/appcolors.dart';
import 'package:messenger/repository/screens/widgests/otpscreen.dart';
import 'package:messenger/repository/screens/widgests/uihelper.dart';

class Loginscreen extends StatelessWidget {
  TextEditingController phoneController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).brightness== Brightness.dark ? AppColors.scaffoldDark:AppColors.scaffoldLight,
        leading:IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(CupertinoIcons.back)) ,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.customText(
                text: "Enter Your Phone Number",
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: "bold",
                context: context
            ),
            SizedBox(height:10),
            UiHelper.customText(
                text: "Please confirm your country code and enter",
                fontSize: 14,
                fontWeight: FontWeight.bold,
                context: context
            ),
            UiHelper.customText(
                text: "your phone number",
                fontSize: 14,
                fontWeight: FontWeight.bold,
                context: context
            ),
            SizedBox(height: 20),
            UiHelper.customTextField(controller: phoneController, text: "Phone Number", TextInputType: TextInputType.number, context: context)

          ],
        ),
      ),
      floatingActionButton: UiHelper.customButton(
        buttonName: "Continue",
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) =>  OTPScreen()),
          );
        },
      ),
      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerFloat,

    );


  }
}
