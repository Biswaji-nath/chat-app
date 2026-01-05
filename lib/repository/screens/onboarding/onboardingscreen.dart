import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:messenger/domain/constant/appcolors.dart';
import 'package:messenger/domain/constant/cubits/themescubit.dart';
import 'package:messenger/repository/screens/widgests/loginscreen.dart';
import 'package:messenger/repository/screens/widgests/uihelper.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).brightness== Brightness.dark ? AppColors.scaffoldDark:AppColors.scaffoldLight,
        actions: [
          IconButton(onPressed: (){
            BlocProvider.of<ThemeCubit>(context).toggleTheme();
          }, icon: Icon(Icons.dark_mode))
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.customImage(
              imgUrl: "onboarding.png",

            ),

            const SizedBox(height: 20),

            UiHelper.customText(
              text: "Connect easily with",
              fontSize: 24,
              fontWeight: FontWeight.bold,
                context: context
            ),

            UiHelper.customText(
              text: "your family and friends",
              fontSize: 24,
              fontWeight: FontWeight.bold,
              context: context
            ),

            UiHelper.customText(
              text: "over countries",
              fontSize: 24,
              fontWeight: FontWeight.bold,
                context: context
            ),
          ],
        ),
      ),
      floatingActionButton: UiHelper.customButton(
        buttonName: "Start Messaging",
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) =>  Loginscreen()),
          );
        },
      ),
      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerFloat,
    );

  }
}
