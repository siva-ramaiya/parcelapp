import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:parcel_app/vendor/profile/profile.dart';

import '../../core/route.dart';
import '../../style/cus_color.dart';
import '../cart/cart.dart';
import '../dashboard/dashboard.dart';
import '../order_status/order_status.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  String _currentTitle = 'Dashboard';

  static final List<Widget> _widgetOptions = <Widget>[
    const Dashboard(),
    const CartScreen(),
    const MyOrder(),
    const VendorProfile(),
  ];

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return; // Already on this tab

    setState(() {
      _selectedIndex = index;
      _currentTitle = _getTitle(index);
    });
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return 'Dashboard';
      case 1:
        return 'Cart';
      case 2:
        return 'Orders';
      case 3:
        return 'vprofile';
      default:
        return 'Dashboard';
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Update selected index based on current route
    final routeName = ModalRoute.of(context)?.settings.name ?? '';
    _updateSelectedIndex(routeName);
  }

  void _updateSelectedIndex(String routeName) {
    int newIndex = 0; // Default to dashboard
    switch (routeName) {
      case AppRoutes.dashboard:
        newIndex = 0;
        break;
      case AppRoutes.cart:
        newIndex = 1;
        break;
      case AppRoutes.orderstaus:
        newIndex = 2;
        break;
      case AppRoutes.vprofile:
        newIndex = 3;
        break;
    }

    if (newIndex != _selectedIndex) {
      setState(() {
        _selectedIndex = newIndex;
        _currentTitle = _getTitle(newIndex);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _widgetOptions),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Custom_Color.primaryColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: BottomNavigationBar(
            backgroundColor: Custom_Color.primaryColor,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white.withOpacity(0.7),
            showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            selectedIconTheme: const IconThemeData(
              color: Colors.white,
              size: 25,
            ),
            unselectedIconTheme: const IconThemeData(
              color: Colors.white70,
              size: 22,
            ),
            selectedLabelStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              height: 1.5,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.normal,
              height: 1.5,
            ),
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.bag),
                activeIcon: Icon(CupertinoIcons.bag_fill),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.track_changes_outlined),
                activeIcon: Icon(Icons.track_changes),
                label: 'Orders',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.person),
                activeIcon: Icon(CupertinoIcons.person_solid),
                label: 'Profile',
              ),
            ],
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
          ),
        ),
      ),
    );
  }
}
