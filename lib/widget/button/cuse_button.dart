import 'package:flutter/material.dart';
import 'package:parcel_app/style/cus_color.dart';

import '../../style/cus_textstyle.dart';

class Custome_Button extends StatelessWidget {
  const Custome_Button(
      {super.key,
      required this.valu,
      required this.height,
      required this.width,
      required this.colorss,
      required this.onclick,
      required this.bgcolors});
  final String valu;
  final double height;
  final double width;
  final Color colorss;
  final Color bgcolors;
  final VoidCallback onclick;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: onclick,
        child: Text(valu,style: Custom_Textstyle.heading(color: Custom_Color.white, fontweight: FontWeight.bold, fontsize: 15.0),),
        style: ElevatedButton.styleFrom(
            backgroundColor: bgcolors,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20))),
      ),
    );
  }
}


class CustomEButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color color;
  final Color textColor;
  final double borderRadius;
  final double height;
  final double width;
  final bool isOutlined;

  const CustomEButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color = Colors.blue,
    this.textColor = Colors.white,
    this.borderRadius = 10,
    this.height = 48,
    this.width = double.infinity,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: isOutlined
          ? OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: color, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: Custom_Textstyle.bodyXSmall(color: Colors.white, fontWeight: FontWeight.bold)
        ),
      )
          : ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
            style: Custom_Textstyle.bodyXSmall(color: Colors.white, fontWeight: FontWeight.bold)
        ),
      ),
    );
  }
}
