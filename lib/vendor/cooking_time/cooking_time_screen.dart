import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../style/cus_color.dart';
import '../../style/cus_textstyle.dart';

class CookingTimeScreen extends StatefulWidget {
  const CookingTimeScreen({Key? key}) : super(key: key);

  @override
  _CookingTimeScreenState createState() => _CookingTimeScreenState();
}

class _CookingTimeScreenState extends State<CookingTimeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool isVeg = true;
  bool isHalal = false;
  bool istravel = false;

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _deliveryDateController = TextEditingController();
  final TextEditingController _lastOrderTimeController =
      TextEditingController();
  final TextEditingController _trainNumberController = TextEditingController();
  final TextEditingController _bogieNumberController = TextEditingController();
  final TextEditingController _seatNumberController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _deliveryDateController.dispose();
    _lastOrderTimeController.dispose();
    _trainNumberController.dispose();
    _bogieNumberController.dispose();
    _seatNumberController.dispose();
    super.dispose();
  }

  Future<void> _selectDateTime(
    BuildContext context,
    TextEditingController controller,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );

    if (picked != null) {
      final TimeOfDay? time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (time != null) {
        final dateTime = DateTime(
          picked.year,
          picked.month,
          picked.day,
          time.hour,
          time.minute,
        );
        setState(() {
          controller.text = DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
        });
      }
    }
  }

  void _showHalalDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Halal Certification'),
          content: const Text(
            'Please provide halal certification for the meat.',
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                setState(() {
                  isHalal = false;
                });
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Upload Receipt'),
              onPressed: () {
                // TODO: Implement receipt upload
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Custom_Color.primaryColor,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/mainscreen');
          },
        ),
        title: Text(
          'I want to Cook Today',
          style: Custom_Textstyle.bodySmall(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Society/Work place'),
            Tab(text: 'Travel'),
          ],
          indicatorColor: Colors.white,
          labelColor: Custom_Color.white,
          labelStyle: Custom_Textstyle.bodyXSmall(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: Custom_Textstyle.labelMedium(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Society/Work place Tab
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Text(
                //   'Parcel',
                //   style: Custom_Textstyle.bodySmall(
                //     color: Colors.black,
                //     fontWeight: FontWeight.bold,
                //   ),
                // ),
                const SizedBox(height: 10),
                TextField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelStyle: Custom_Textstyle.labelMedium(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),

                    labelText: 'Title of the Dish',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text(
                    //   'Veg / Non-Veg:',
                    //   style: Custom_Textstyle.bodySmall(
                    //     color: Colors.black,
                    //     fontWeight: FontWeight.bold,
                    //   ),
                    // ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          isVeg ? 'Veg' : 'Non-Veg',
                          style: Custom_Textstyle.labelMedium(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Switch(
                          value: isVeg,
                          onChanged: (value) {
                            setState(() {
                              isVeg = value;
                              if (isVeg) {
                                isHalal = false;
                              }
                            });
                          },

                          activeColor: Colors.green,
                          inactiveThumbColor: Colors.red,
                        ),
                        if (!isVeg) ...[
                          const SizedBox(width: 20),
                          const Text('Halal:'),
                          const SizedBox(width: 10),
                          Switch(
                            value: isHalal,
                            onChanged: (value) {
                              if (value) {
                                _showHalalDialog();
                              } else {
                                setState(() {
                                  isHalal = value;
                                });
                              }
                            },
                            activeColor: Colors.green,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _descriptionController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelStyle: Custom_Textstyle.labelMedium(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),

                    labelText: 'Description of the food',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelStyle: Custom_Textstyle.labelMedium(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),

                    labelText: 'Price (₹)',
                    border: OutlineInputBorder(),
                    prefixText: '₹ ',
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _deliveryDateController,
                  readOnly: true,
                  onTap: () =>
                      _selectDateTime(context, _deliveryDateController),
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelStyle: Custom_Textstyle.labelMedium(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),

                    labelText: 'Delivery Date/Time',
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.calendar_today),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Delivery Location',
                  style: Custom_Textstyle.bodySmall(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Container(
                          color: Colors.grey[200],
                          child: const Center(
                            child: Icon(
                              Icons.map,
                              size: 50,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 10,
                                  ),
                                  labelStyle: Custom_Textstyle.labelMedium(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),

                                  labelText: 'Floor Number',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextFormField(
                                decoration: InputDecoration(
                                  labelText: 'House Number',
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 10,
                                  ),
                                  labelStyle: Custom_Textstyle.labelMedium(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 10,
                                  ),
                                  labelStyle: Custom_Textstyle.labelMedium(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),

                                  labelText: 'Registered building Name',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _lastOrderTimeController,
                  readOnly: true,
                  onTap: () =>
                      _selectDateTime(context, _lastOrderTimeController),
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelStyle: Custom_Textstyle.labelMedium(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),

                    labelText: 'Last time to place the order',
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.access_time),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implement publish dish functionality
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Custom_Color.primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Publish Dish',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),

          // Travel Tab
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Text(
                //   'Train / Bus',
                //   style: Custom_Textstyle.bodySmall(
                //     color: Colors.black,
                //     fontWeight: FontWeight.bold,
                //   ),
                // ),
                const SizedBox(height: 10),
                TextField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: 'Title of the Dish',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelStyle: Custom_Textstyle.labelMedium(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text(
                    //   'Veg / Non-Veg:',
                    //   style: Custom_Textstyle.bodySmall(
                    //     color: Colors.black,
                    //     fontWeight: FontWeight.bold,
                    //   ),
                    // ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          isVeg ? 'Veg' : 'Non-Veg',
                          style: Custom_Textstyle.labelMedium(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Switch(
                          value: isVeg,
                          onChanged: (value) {
                            setState(() {
                              isVeg = value;
                              if (isVeg) {
                                isHalal = false;
                              }
                            });
                          },

                          activeColor: Colors.green,
                          inactiveThumbColor: Colors.red,
                        ),
                        if (!isVeg) ...[
                          const SizedBox(width: 20),
                          const Text('Halal:'),
                          const SizedBox(width: 10),
                          Switch(
                            value: isHalal,
                            onChanged: (value) {
                              if (value) {
                                _showHalalDialog();
                              } else {
                                setState(() {
                                  isHalal = value;
                                });
                              }
                            },
                            activeColor: Colors.green,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _descriptionController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Description of the food',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelStyle: Custom_Textstyle.labelMedium(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),

                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Price (₹)',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelStyle: Custom_Textstyle.labelMedium(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),

                    prefixText: '₹ ',
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      istravel ? 'Bus' : 'Train',
                      style: Custom_Textstyle.labelMedium(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    // MAIN SWITCH (Bus/Train)
                    Switch(
                      value: istravel,
                      onChanged: (value) {
                        setState(() {
                          istravel = value;
                          // When switching to Bus, turn off Halal
                          if (istravel) {
                            isHalal = false;
                          }
                        });
                      },
                      activeColor: Colors.green,
                      inactiveThumbColor: Colors.red,
                    ),
                  ],
                ),

                TextField(
                  controller: _trainNumberController,
                  decoration: InputDecoration(
                    labelText: 'Train Name/Number & Bus Number',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelStyle: Custom_Textstyle.labelMedium(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _trainNumberController,
                  decoration: InputDecoration(
                    labelText: 'Travel Route',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelStyle: Custom_Textstyle.labelMedium(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _bogieNumberController,
                  decoration: InputDecoration(
                    labelText: 'Bogie Number',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelStyle: Custom_Textstyle.labelMedium(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _seatNumberController,
                  decoration: InputDecoration(
                    labelText: 'Seat Number',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelStyle: Custom_Textstyle.labelMedium(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implement publish dish functionality for travel
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Custom_Color.primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Publish Dish',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
