import 'package:flutter/material.dart';
import 'package:messenger/domain/constant/appcolors.dart';
import 'package:messenger/repository/screens/profile/profilescreen.dart';
import 'package:messenger/repository/screens/widgests/uihelper.dart';
import 'package:pinput/pinput.dart';

class OTPScreen extends StatelessWidget {
  TextEditingController otpController=TextEditingController();



  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: isDark ? AppColors.otpDark : AppColors.otpLight,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.digitDark : AppColors.digitLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.otpBorderDark : AppColors.otpBorderLight,
        ),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      borderRadius: BorderRadius.circular(7),
      border: Border.all(color: Colors.blue),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
      ),
    );

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.customText(
                text: "Enter Code",
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: "bold",
                context: context
            ),
            SizedBox(height: 5),
            UiHelper.customText(
                text: "We have sent you an SMS with the code to ",
                fontSize: 14,
                context: context
            ),
            UiHelper.customText(
                text: "We have sent you an SMS with the code to ",
                fontSize: 14,
                context: context
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Pinput(
                onCompleted: (pin) {
                  Navigator.push(context,MaterialPageRoute(builder:(context)=>Profilescreen() ));
                },
                autofocus: true,
                controller: otpController,
                length: 4,

                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: focusedPinTheme,
                submittedPinTheme: submittedPinTheme,
                showCursor: true,

              ),
            ),
        SizedBox(height: 30),
        GestureDetector(
        onTap: () {
      debugPrint("Resend OTP clicked");
      // call resend OTP API here
    },
    child: Text(
    "Resend OTP",
    style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: isDark
    ? AppColors.resendOtpDark
        : AppColors.resendOtpLight,
    ),
    ),
    ),


    ],
        ),
      ),
    );

  }
}
