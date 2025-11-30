import 'package:flutter/material.dart';
import 'package:parcel_app/core/route.dart';
import 'package:parcel_app/splashscreen/splashscreen.dart';
import 'package:parcel_app/vendor/Invendory/report.dart';
import 'package:parcel_app/vendor/dashboard/dashboard.dart';
import 'package:parcel_app/vendor/faq/faq.dart';
import 'package:parcel_app/vendor/orders/customer_orders.dart';
import 'package:parcel_app/vendor/profile/profile.dart';
import 'package:parcel_app/vendor/wallet/wallet_screen.dart';
import '../authentication/view/change_password.dart';
import '../authentication/view/forgot_password.dart';
import '../authentication/view/login.dart';
import '../authentication/view/otp_verification.dart';
import '../authentication/view/register.dart';
import '../customer/about_menu/about_menu.dart';
import '../customer/cart/cart.dart';
import '../customer/checkout/checkout_screen.dart';
import '../customer/dashboard/dashboard.dart';
import '../customer/main_screen/main_screen.dart';
import '../customer/order_status/order_status.dart';

import '../customer/profile_settings/settings/settings.dart';
import '../customer/search/search_menu.dart';
import '../vendor/cooking_time/cooking_time_screen.dart';
import '../vendor/referral/referral_program_screen.dart';

class AppRouteManager {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.wallet:
        return MaterialPageRoute(builder: (_) => const WalletScreen());
      case AppRoutes.splashscreen:
        return _buildRoute(const Splash(), settings);
      case AppRoutes.login:
        return _buildRoute(const Login(), settings);
      case AppRoutes.register:
        return _buildRoute(const Register(), settings);
      case AppRoutes.forgotpassword:
        return _buildRoute(const ForgotPassword(), settings);
      case AppRoutes.otpverification:
        return _buildRoute(const OtpVerification(), settings);
      case AppRoutes.changepassword:
        return _buildRoute(const ChangePassword(), settings);

      //Customer Route Manager

      case AppRoutes.mainscreen:
        return _buildRoute(const MainScreen(), settings);
      case AppRoutes.dashboard:
        return _buildRoute(const Dashboard(), settings);
      case AppRoutes.cart:
        return _buildRoute(const CartScreen(), settings);
      case AppRoutes.orderstaus:
        return _buildRoute(const MyOrder(), settings);

      case AppRoutes.settings:
        return _buildRoute(const Settings(), settings);

      case AppRoutes.searchmenu:
        return _buildRoute(const SearchMenu(), settings);
      case AppRoutes.checkout:
        return _buildRoute(const CheckoutScreen(), settings);
      case AppRoutes.aboutmenu:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildRoute(
          AboutMenu(kitchenName: args?['kitchenName'] as String? ?? ''),
          settings,
        );

      //Customer Route Manager
      case AppRoutes.vdashboard:
        return _buildRoute(const VendorDashboard(), settings);
      case AppRoutes.cookingTime:
        return MaterialPageRoute(builder: (_) => const CookingTimeScreen());
      case AppRoutes.referralProgram:
        return MaterialPageRoute(builder: (_) => const ReferralProgramScreen());
      case AppRoutes.neworder:
        return MaterialPageRoute(builder: (_) => const VendorOrderTracking());
      case AppRoutes.inventory:
        return MaterialPageRoute(builder: (_) => const IncentivesScreen());
      case AppRoutes.vprofile:
        return MaterialPageRoute(builder: (_) => const VendorProfile());
      case AppRoutes.cusfaq:
        return MaterialPageRoute(builder: (_) => FAQScreen());

      default:
        return _buildRoute(
          Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
          settings,
        );
    }
  }

  static PageRouteBuilder _buildRoute(Widget child, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);

        return SlideTransition(position: offsetAnimation, child: child);
      },
    );
  }
}
