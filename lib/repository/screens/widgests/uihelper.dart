import 'package:flutter/material.dart';
import 'package:messenger/domain/constant/appcolors.dart';

class UiHelper {
  // Image helper
  static Widget customImage({
    required String imgUrl,
    BoxFit fit = BoxFit.contain,
  }) {
    return Image.asset("assets/images/$imgUrl", fit: fit);
  }

  // Text helper
  static Widget customText({
    required String text,
    double? fontSize,
    FontWeight? fontWeight,
    String? fontFamily,
    TextAlign? textAlign,
    Color? color,
    required BuildContext context,
  }) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight ?? FontWeight.normal, // Regular
        fontFamily: fontFamily,
        color:
            color ??
            (Theme.of(context).brightness == Brightness.dark
                ? AppColors.textDark
                : AppColors.textLight),
      ),
    );
  }

  static Widget customButton({
    required String buttonName,
    required VoidCallback onPressed,
    Color? buttonColor,
  }) {
    return SizedBox(
      height: 45,
      width: 350,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor ?? AppColors.buttonLight,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          buttonName,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontFamily: "bold"
          ),
        ),
      ),
    );
  }

  static customTextField({
    required TextEditingController controller,
    required String text,
    required TextInputType,
    required BuildContext context,
  }) {
    return Container(
      height: 45,
      width: 350,
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.containerDark
            : AppColors.containerLight,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Padding(
        padding: const EdgeInsets.all(1),
        child: TextField(
          controller: controller,
          keyboardType: TextInputType,
          decoration: InputDecoration(
            hintText: text,
            hintStyle: TextStyle(color: Theme.of(context).brightness==Brightness.dark ? AppColors.hintTextDark : AppColors.hintTextLight,fontSize: 14),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          ),
        ),
      ),
    );
  }
}
