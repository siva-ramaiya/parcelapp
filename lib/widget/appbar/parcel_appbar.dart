import 'package:flutter/material.dart';
import 'package:parcel_app/style/cus_textstyle.dart';
import '../../style/cus_color.dart';

class ParcelAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final IconData leadingIcon;
  final VoidCallback? onLeadingPressed;
  const ParcelAppbar({super.key, required this.title ,this.onLeadingPressed, required this.leadingIcon});

  @override
  Widget build(BuildContext context) {
    return  AppBar(
      elevation: 0,
      backgroundColor: Custom_Color.primaryColor,
      centerTitle: true,
      leading: IconButton(
        icon: Icon(
          leadingIcon,
          color: Colors.white,
          size: 20,
        ),
        onPressed: onLeadingPressed,
      ),
      title: Text(
        '$title',
        style: Custom_Textstyle.bodySmall(color: Colors.white, fontWeight: FontWeight.w600),
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(50);
}
