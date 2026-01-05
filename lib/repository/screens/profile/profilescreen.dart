import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:messenger/domain/constant/appcolors.dart';
import 'package:messenger/repository/screens/widgests/uihelper.dart';

class Profilescreen extends StatefulWidget {
  const Profilescreen({super.key});

  @override
  State<Profilescreen> createState() => _ProfilescreenState();
}

class _ProfilescreenState extends State<Profilescreen> {
  final TextEditingController firstnameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();

  @override
  void dispose() {
    firstnameController.dispose();
    lastnameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).brightness== Brightness.dark ? AppColors.scaffoldDark:AppColors.scaffoldLight,
        leading:IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(CupertinoIcons.back)) ,
        title: UiHelper.customText(
            text: "your profile",
            fontSize: 18,
            fontWeight: FontWeight.bold,
            context: context
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Theme.of(context).brightness == Brightness.dark
            ? UiHelper.customImage(imgUrl:"dark-avatar.png")
            : UiHelper.customImage(imgUrl:"change-avatar.png"),

          SizedBox(height: 30),
            UiHelper.customTextField(
               controller:firstnameController,
                text: "First Name (required)",
                context: context,
                TextInputType: TextInputType.name
            ),
            SizedBox(height: 10,),
            UiHelper.customTextField(
                controller:lastnameController,
                text: "Last Name (required)",
                context: context,
                TextInputType: TextInputType.name
            ),

          ],
        ),
      ),
      floatingActionButtonLocation:FloatingActionButtonLocation.centerFloat ,
      floatingActionButton:UiHelper.customButton(buttonName: "Save",onPressed: () { }) ,

    );
  }
}
