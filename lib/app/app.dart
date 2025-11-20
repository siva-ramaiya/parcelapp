import 'package:flutter/material.dart';
import 'package:parcel_app/core/route_manager.dart';
import 'package:provider/provider.dart';
import '../core/route.dart';
import '../customer/cart/cart_model.dart';
import '../style/cus_color.dart';

class ParcelApp extends StatelessWidget {
  const ParcelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Parcel App',
        theme: ThemeData(
          primaryColor: Custom_Color.primaryColor,
          colorScheme: ColorScheme.light(
            primary: Custom_Color.primaryColor,
            secondary: Custom_Color.secondaryColor,
            background: Colors.white,
          ),
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.black),
            titleTextStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        initialRoute: AppRoutes.splashscreen,
        onGenerateRoute: AppRouteManager.generateRoute,
      ),
    );
  }
}