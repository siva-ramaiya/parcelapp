import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/route.dart';
import '../../style/cus_color.dart';
import '../../style/cus_textstyle.dart';
import 'common/dashboard_header.dart';
import 'common/kitchen_toggle_buttons.dart';
import 'common/travel_card.dart';
import 'common/workplace_card.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  String _selectedKitchenType = 'Workplace/Society';

  // NEW - date & time filters
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

  void _onKitchenTypeChanged(String type) {
    setState(() {
      _selectedKitchenType = type;
    });
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // ------------ NEW DATE PICKER ---------------
  Future<void> pickDate() async {
    DateTime? result = await showDatePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      initialDate: selectedDate,
    );

    if (result != null) {
      setState(() {
        selectedDate = result;
      });
    }
  }

  // ------------ NEW TIME PICKER ---------------
  Future<void> pickTime() async {
    TimeOfDay? result = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );

    if (result != null) {
      setState(() {
        selectedTime = result;
      });
    }
  }

  // Drawer Menu items
  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String routeName,
    Map<String, dynamic>? arguments,
    bool isLogout = false,
  }) {
    return ListTile(
      leading: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: isLogout
              ? Colors.red.withOpacity(0.1)
              : Custom_Color.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: isLogout ? Colors.red : Custom_Color.primaryColor,
          size: 15,
        ),
      ),
      title: Text(
        title,
        style: Custom_Textstyle.caption(
          color: isLogout ? Colors.red : Colors.black87,
          fontWeight: FontWeight.bold,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      onTap: () {
        Navigator.pushNamed(context, routeName, arguments: arguments);
      },
    );
  }

  void _openSortDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  @override
  Widget build(BuildContext context) {
    // Format Date
    String formattedDate =
        "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}";

    // Format Time
    final hour = selectedTime.hourOfPeriod;
    final minute = selectedTime.minute.toString().padLeft(2, '0');
    final amPm = selectedTime.period == DayPeriod.am ? "AM" : "PM";

    return WillPopScope(
      onWillPop: () async {
        SystemNavigator.pop();
        return false;
      },
      child: Scaffold(
        key: _scaffoldKey,
        drawer: Drawer(
          width: MediaQuery.of(context).size.width * 0.8,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                color: Custom_Color.primaryColor,
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        size: 50,
                        color: Custom_Color.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'John Doe',
                      style: Custom_Textstyle.bodySmall(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'johndoe@example.com',
                          style: Custom_Textstyle.bodyXSmall(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ),
                  ],
                ),
              ),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 8,
                  ),
                  children: [
                    _buildMenuItem(
                      context: context,
                      icon: Icons.person,
                      title: 'Profile',
                      routeName: AppRoutes.vprofile,
                    ),
                    _buildMenuItem(
                      context: context,
                      icon: Icons.restaurant,
                      title: 'I am Cooking Today',
                      routeName: AppRoutes.cookingTime,
                    ),
                    _buildMenuItem(
                      context: context,
                      icon: Icons.wallet_giftcard,
                      title: 'Pooling Wallet',
                      routeName: AppRoutes.wallet,
                    ),
                    _buildMenuItem(
                      context: context,
                      icon: Icons.room_preferences,
                      title: 'Reference',
                      routeName: AppRoutes.referralProgram,
                    ),
                    _buildMenuItem(
                      context: context,
                      icon: Icons.credit_card,
                      title: 'OrderStatus',
                      routeName: AppRoutes.neworder,
                    ),
                    _buildMenuItem(
                      context: context,
                      icon: Icons.report,
                      title: 'Incentive',
                      routeName: AppRoutes.inventory,
                    ),
                    _buildMenuItem(
                      context: context,
                      icon: Icons.settings,
                      title: 'Settings',
                      routeName: AppRoutes.settings,
                    ),
                    _buildMenuItem(
                      context: context,
                      icon: Icons.event_note_sharp,
                      title: 'FAQ',
                      routeName: AppRoutes.cusfaq,
                    ),
                    // _buildMenuItem(
                    //   context: context,
                    //   icon: Icons.event_note_sharp,
                    //   title: 'My Order',
                    //   routeName: AppRoutes.orderstaus,
                    // ),
                  ],
                ),
              ),

              ListTile(
                leading: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.power_settings_new,
                    color: Colors.red,
                    size: 15,
                  ),
                ),
                title: Text(
                  'Logout',
                  style: Custom_Textstyle.caption(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.login,
                    (route) => false,
                  );
                },
              ),
            ],
          ),
        ),

        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DashboardHeader(onSortPressed: _openSortDrawer),
            KitchenToggleButtons(onToggle: _onKitchenTypeChanged),
            const SizedBox(height: 10),
            // ---------------- DATE & TIME FILTER ROW ----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Date Filter Button
                InkWell(
                  onTap: pickDate,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 18),
                        const SizedBox(width: 5),
                        Text(
                          "Date: $formattedDate",
                          style: Custom_Textstyle.bodyXSmall(
                            fontWeight: FontWeight.bold,
                            color: Custom_Color.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Time Filter Button
                InkWell(
                  onTap: pickTime,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.access_time, size: 18),
                        const SizedBox(width: 5),
                        Text(
                          "Time: $hour:${minute} $amPm",
                          style: Custom_Textstyle.bodyXSmall(
                            fontWeight: FontWeight.bold,
                            color: Custom_Color.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Show card based on toggle selection (scrollable only)
            Expanded(
              child: _selectedKitchenType == 'Workplace/Society'
                  ? WorkplaceCard()
                  : TravelCard(),
            ),
          ],
        ),
      ),
    );
  }
}
