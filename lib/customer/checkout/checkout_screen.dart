import 'package:flutter/material.dart';
import 'package:parcel_app/style/cus_color.dart';
import 'package:parcel_app/widget/appbar/parcel_appbar.dart';
import 'package:provider/provider.dart';
import 'package:lottie/lottie.dart';
import '../../style/cus_textstyle.dart';
import '../cart/cart_model.dart';
import 'address_model.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  AddressType _selectedAddressType = AddressType.home;
  PaymentMethod _selectedPaymentMethod = PaymentMethod.card;
  final List<Address> _addresses = [
    // Sample addresses - in a real app, these would come from a database
    Address(
      id: '1',
      type: AddressType.home,
      customerName: 'John Doe',
      phoneNumber: '+1 234 567 890',
      address: '123 Main St',
      doorNo: 'Apt 4B',
      city: 'New York',
      isDefault: true,
    ),
    Address(
      id: '2',
      type: AddressType.train,
      customerName: 'John Doe',
      phoneNumber: '+1 234 567 890',
      stationName: 'Grand Central Station',
      compartment: 'Coach 5, Seat 12',
      isDefault: false,
    ),
  ];

  Address get selectedAddress => _addresses.firstWhere(
    (addr) => addr.type == _selectedAddressType,
    orElse: () => _addresses.first,
  );

  @override
  void initState() {
    super.initState();
    _ensureSingleAddressTypeEnabled();
  }

  void _ensureSingleAddressTypeEnabled() {
    final homeEnabled = _addresses.any(
      (a) => a.type == AddressType.home && a.isEnabled,
    );
    final trainEnabled = _addresses.any(
      (a) => a.type == AddressType.train && a.isEnabled,
    );

    // If both are disabled, enable home by default
    if (!homeEnabled && !trainEnabled) {
      final homeIndex = _addresses.indexWhere(
        (a) => a.type == AddressType.home,
      );
      if (homeIndex != -1) {
        setState(() {
          _addresses[homeIndex] = _addresses[homeIndex].copyWith(
            isEnabled: true,
          );
        });
      }
    }
  }

  void _toggleAddressType(AddressType type) {
    setState(() {
      // Toggle the selected type
      final currentIndex = _addresses.indexWhere((a) => a.type == type);
      if (currentIndex != -1) {
        final currentAddress = _addresses[currentIndex];
        _addresses[currentIndex] = currentAddress.copyWith(
          isEnabled: !currentAddress.isEnabled,
        );
      }

      // If we're disabling the currently selected type, switch to the other one
      if (_selectedAddressType == type &&
          _addresses[_addresses.indexWhere((a) => a.type == type)].isEnabled ==
              false) {
        _selectedAddressType = type == AddressType.home
            ? AddressType.train
            : AddressType.home;
      }

      // Ensure at least one address type is always enabled
      _ensureSingleAddressTypeEnabled();
    });
  }

  Future<void> _showPaymentMethodDialog() async {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Select Payment Method',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Inter",
                ),
              ),
              const SizedBox(height: 20),
              _buildPaymentOption(
                'Credit / Debit Card',
                Icons.credit_card,
                PaymentMethod.card,
              ),
              _buildPaymentOption(
                'Net Banking',
                Icons.account_balance,
                PaymentMethod.netBanking,
              ),
              _buildPaymentOption('UPI', Icons.payment, PaymentMethod.upi),
              _buildPaymentOption(
                'Wallets',
                Icons.account_balance_wallet,
                PaymentMethod.wallet,
              ),
              _buildPaymentOption(
                'Cash on Delivery',
                Icons.money,
                PaymentMethod.cod,
                showDivider: false,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF184D2E),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'PROCEED TO PAY ₹1,199',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPaymentOption(
    String title,
    IconData icon,
    PaymentMethod method, {
    bool showDivider = true,
  }) {
    final isSelected = _selectedPaymentMethod == method;
    return Column(
      children: [
        ListTile(
          onTap: () {
            setState(() {
              _selectedPaymentMethod = method;
            });
          },
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF184D2E).withOpacity(0.1)
                  : Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: isSelected ? const Color(0xFF184D2E) : Colors.black,
            ),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? const Color(0xFF184D2E) : Colors.black,
            ),
          ),
          trailing: isSelected
              ? const Icon(Icons.check_circle, color: Color(0xFF184D2E))
              : null,
        ),
        if (showDivider) const Divider(height: 1, thickness: 1),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushNamed(context, '/cart');
        return false; // Prevent default back button behavior
      },
      child: Scaffold(
        appBar: ParcelAppbar(
          title: 'Checkout',
          leadingIcon: (Icons.arrow_back_ios_new),
          onLeadingPressed: () {
            Navigator.pop(context);
          },
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Delivery Address Section
              // _buildSectionHeader('Delivery Address'),
              const SizedBox(height: 10),
              // _buildAddressCard(),
              const SizedBox(height: 24),

              // Payment Method Section
              _buildSectionHeader('Payment Method'),
              const SizedBox(height: 12),
              _buildPaymentMethodSelector(),
              const SizedBox(height: 24),

              // Order Summary Section
              _buildSectionHeader('Order Summary'),
              const SizedBox(height: 12),
              _buildOrderSummary(),
              const SizedBox(height: 40),
            ],
          ),
        ),
        bottomNavigationBar: _buildCheckoutButton(),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: Custom_Textstyle.bodySmall(
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // Widget _buildAddressTypeSelector() {
  //   final homeAddress = _addresses.firstWhere(
  //     (a) => a.type == AddressType.home,
  //     orElse: () => Address(
  //       id: 'temp',
  //       type: AddressType.home,
  //       customerName: '',
  //       phoneNumber: '',
  //       isEnabled: false,
  //     ),
  //   );

  //   final trainAddress = _addresses.firstWhere(
  //     (a) => a.type == AddressType.train,
  //     orElse: () => Address(
  //       id: 'temp',
  //       type: AddressType.train,
  //       customerName: '',
  //       phoneNumber: '',
  //       isEnabled: false,
  //     ),
  //   );

  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.center,
  //     children: [
  //       _buildAddressTypeButton(
  //         'Home',
  //         icon: Icons.home,
  //         isSelected: _selectedAddressType == AddressType.home,
  //         isEnabled: homeAddress.isEnabled,
  //         onTap: () => setState(() => _selectedAddressType = AddressType.home),
  //         onToggle: (enabled) => _toggleAddressType(AddressType.home),
  //       ),
  //       const SizedBox(width: 12),
  //       _buildAddressTypeButton(
  //         'Train',
  //         icon: Icons.train,
  //         isSelected: _selectedAddressType == AddressType.train,
  //         isEnabled: trainAddress.isEnabled,
  //         onTap: () => setState(() => _selectedAddressType = AddressType.train),
  //         onToggle: (enabled) => _toggleAddressType(AddressType.train),
  //       ),
  //     ],
  //   );
  // }

  // Widget _buildAddressTypeButton(
  //   String label, {
  //   required bool isSelected,
  //   required bool isEnabled,
  //   required VoidCallback onTap,
  //   required IconData icon,
  //   required Function(bool) onToggle,
  // }) {
  //   return GestureDetector(
  //     onTap: onTap,
  //     child: Container(
  //       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
  //       decoration: BoxDecoration(
  //         color: isSelected ? const Color(0xFF184D2E) : Colors.grey[200],
  //         borderRadius: BorderRadius.circular(20),
  //       ),
  //       child: Row(
  //         children: [
  //           Icon(icon, color: isSelected ? Colors.white : Colors.black),
  //           SizedBox(width: 10),
  //           Text(
  //             label,
  //             style: Custom_Textstyle.bodySmall(
  //               color: isSelected ? Colors.white : Colors.black,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // Future<void> _showEditAddressDialog() async {
  //   final address = selectedAddress;
  //   final nameController = TextEditingController(text: address.customerName);
  //   final phoneController = TextEditingController(text: address.phoneNumber);
  //   final addressController = TextEditingController(text: address.address);
  //   final doorNoController = TextEditingController(text: address.doorNo);
  //   final cityController = TextEditingController(text: address.city);
  //   final stationController = TextEditingController(text: address.stationName);
  //   final compartmentController = TextEditingController(
  //     text: address.compartment,
  //   );

  //   // Set the initial address type based on the selected address
  //   AddressType currentAddressType = address.type;

  //   return showDialog<void>(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return StatefulBuilder(
  //         builder: (context, setState) {
  //           return AlertDialog(
  //             backgroundColor: Colors.white,
  //             titleTextStyle: Custom_Textstyle.title(
  //               color: Colors.black,
  //               fontweight: FontWeight.bold,
  //               fontsize: 16.0,
  //             ),
  //             title: const Text('Edit Address'),
  //             content: SingleChildScrollView(
  //               child: Column(
  //                 mainAxisSize: MainAxisSize.min,
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Row(
  //                     children: [
  //                       const Text('Address Type'),
  //                       const SizedBox(width: 8),
  //                       Row(
  //                         children: [
  //                           if (address.type == AddressType.home)
  //                             _buildAddressTypeChip('Home', isSelected: true)
  //                           else
  //                             _buildAddressTypeChip('Train', isSelected: true),
  //                         ],
  //                       ),
  //                     ],
  //                   ),
  //                   const SizedBox(height: 16),
  //                   TextField(
  //                     controller: nameController,
  //                     decoration: const InputDecoration(
  //                       contentPadding: EdgeInsets.symmetric(
  //                         horizontal: 10,
  //                         vertical: 10,
  //                       ),
  //                       labelText: 'Full Name',
  //                       border: OutlineInputBorder(),
  //                     ),
  //                   ),
  //                   const SizedBox(height: 12),
  //                   TextField(
  //                     controller: phoneController,
  //                     decoration: const InputDecoration(
  //                       contentPadding: EdgeInsets.symmetric(
  //                         horizontal: 10,
  //                         vertical: 10,
  //                       ),
  //                       labelText: 'Phone Number',
  //                       border: OutlineInputBorder(),
  //                     ),
  //                     keyboardType: TextInputType.phone,
  //                   ),
  //                   const SizedBox(height: 16),
  //                   if (address.type == AddressType.home) ...[
  //                     // Home address fields
  //                     TextField(
  //                       controller: addressController,
  //                       decoration: const InputDecoration(
  //                         contentPadding: EdgeInsets.symmetric(
  //                           horizontal: 10,
  //                           vertical: 10,
  //                         ),
  //                         labelText: 'Address',
  //                         border: OutlineInputBorder(),
  //                       ),
  //                       maxLines: 2,
  //                     ),
  //                     const SizedBox(height: 12),
  //                     Row(
  //                       children: [
  //                         Expanded(
  //                           flex: 2,
  //                           child: TextField(
  //                             controller: doorNoController,
  //                             decoration: const InputDecoration(
  //                               labelText: 'Door No',
  //                               contentPadding: EdgeInsets.symmetric(
  //                                 horizontal: 10,
  //                                 vertical: 10,
  //                               ),
  //                               border: OutlineInputBorder(),
  //                             ),
  //                           ),
  //                         ),
  //                         const SizedBox(width: 12),
  //                         Expanded(
  //                           flex: 3,
  //                           child: TextField(
  //                             controller: cityController,
  //                             decoration: const InputDecoration(
  //                               contentPadding: EdgeInsets.symmetric(
  //                                 horizontal: 10,
  //                                 vertical: 10,
  //                               ),
  //                               labelText: 'City',
  //                               border: OutlineInputBorder(),
  //                             ),
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ] else ...[
  //                     // Train address fields
  //                     TextField(
  //                       controller: stationController,
  //                       decoration: const InputDecoration(
  //                         contentPadding: EdgeInsets.symmetric(
  //                           horizontal: 10,
  //                           vertical: 10,
  //                         ),
  //                         labelText: 'Station Name',
  //                         border: OutlineInputBorder(),
  //                       ),
  //                     ),
  //                     const SizedBox(height: 12),
  //                     TextField(
  //                       controller: compartmentController,
  //                       decoration: const InputDecoration(
  //                         contentPadding: EdgeInsets.symmetric(
  //                           horizontal: 10,
  //                           vertical: 10,
  //                         ),
  //                         labelText: 'Compartment',
  //                         border: OutlineInputBorder(),
  //                       ),
  //                     ),
  //                   ],
  //                 ],
  //               ),
  //             ),
  //             actions: <Widget>[
  //               OutlinedButton(
  //                 style: OutlinedButton.styleFrom(
  //                   side: const BorderSide(color: Colors.red),
  //                 ),
  //                 onPressed: () => Navigator.of(context).pop(),
  //                 child: Text(
  //                   'Cancel',
  //                   style: Custom_Textstyle.title(
  //                     color: Colors.red,
  //                     fontweight: FontWeight.bold,
  //                     fontsize: 12.0,
  //                   ),
  //                 ),
  //               ),
  //               ElevatedButton(
  //                 onPressed: () {
  //                   // Update the address
  //                   final updatedAddress = Address(
  //                     id: address.id,
  //                     type: _selectedAddressType,
  //                     customerName: nameController.text.trim(),
  //                     phoneNumber: phoneController.text.trim(),
  //                     address: _selectedAddressType == AddressType.home
  //                         ? addressController.text.trim()
  //                         : null,
  //                     doorNo: _selectedAddressType == AddressType.home
  //                         ? doorNoController.text.trim()
  //                         : null,
  //                     city: _selectedAddressType == AddressType.home
  //                         ? cityController.text.trim()
  //                         : null,
  //                     stationName: _selectedAddressType == AddressType.train
  //                         ? stationController.text.trim()
  //                         : null,
  //                     compartment: _selectedAddressType == AddressType.train
  //                         ? compartmentController.text.trim()
  //                         : null,
  //                     isDefault: address.isDefault,
  //                   );

  //                   // Update the address in the list
  //                   setState(() {
  //                     final index = _addresses.indexWhere(
  //                       (a) => a.id == address.id,
  //                     );
  //                     if (index != -1) {
  //                       _addresses[index] = updatedAddress;
  //                     }
  //                   });

  //                   Navigator.of(context).pop();
  //                 },
  //                 style: ElevatedButton.styleFrom(
  //                   backgroundColor: const Color(0xFF184D2E),
  //                 ),
  //                 child: Text(
  //                   'Save',
  //                   style: Custom_Textstyle.title(
  //                     color: Colors.white,
  //                     fontweight: FontWeight.bold,
  //                     fontsize: 12.0,
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           );
  //         },
  //       );
  //     },
  //   );
  // }

  // Widget _buildAddressTypeChip(
  //   String label, {
  //   required bool isSelected,
  //   VoidCallback? onTap,
  // }) {
  //   return GestureDetector(
  //     onTap: onTap,
  //     behavior: HitTestBehavior.opaque,
  //     child: Container(
  //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
  //       decoration: BoxDecoration(
  //         color: isSelected ? const Color(0xFF184D2E) : Colors.grey[200],
  //         borderRadius: BorderRadius.circular(20),
  //       ),
  //       child: Text(
  //         label,
  //         style: TextStyle(
  //           color: isSelected ? Colors.white : Colors.black,
  //           fontWeight: FontWeight.w500,
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // Widget _buildAddressCard() {
  //   final address = selectedAddress;
  //   return Card(
  //     color: Colors.white,
  //     elevation: 5,
  //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  //     child: Padding(
  //       padding: const EdgeInsets.all(10),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //             children: [
  //               Text(
  //                 'Deliver to: ${_selectedAddressType == AddressType.home ? 'Home' : 'Train'}\n${address.customerName}',
  //                 style: Custom_Textstyle.title(
  //                   color: Custom_Color.primaryColor,
  //                   fontweight: FontWeight.bold,
  //                   fontsize: 14.0,
  //                 ),
  //               ),
  //               TextButton.icon(
  //                 onPressed: _showEditAddressDialog,
  //                 icon: Icon(Icons.edit, color: const Color(0xFF184D2E)),
  //                 label: Text(
  //                   'Change',
  //                   style: Custom_Textstyle.title(
  //                     color: const Color(0xFF184D2E),
  //                     fontweight: FontWeight.bold,
  //                     fontsize: 13.0,
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //           const SizedBox(height: 8),
  //           if (address.type == AddressType.home) ...[
  //             Text(
  //               'Addres: ${address.address}',
  //               style: Custom_Textstyle.bodyXSmall(
  //                 color: Colors.grey.shade800,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             Text(
  //               'Door No: ${address.doorNo}',
  //               style: Custom_Textstyle.bodyXSmall(
  //                 color: Colors.grey.shade800,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             Text(
  //               'City: ${address.city}',
  //               style: Custom_Textstyle.bodyXSmall(
  //                 color: Colors.grey.shade800,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //           ] else ...[
  //             Text(
  //               'Station: ${address.stationName}',
  //               style: Custom_Textstyle.bodyXSmall(
  //                 color: Colors.grey.shade800,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             Text(
  //               'Compartment: ${address.compartment}',
  //               style: Custom_Textstyle.bodyXSmall(
  //                 color: Colors.grey.shade800,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //           ],
  //           const SizedBox(height: 8),
  //           Text(
  //             'Phone: ${address.phoneNumber}',
  //             style: Custom_Textstyle.bodyXSmall(
  //               color: Colors.grey.shade800,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildPaymentMethodSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildPaymentMethodTile(
          'Credit / Debit Card',
          Icons.credit_card,
          PaymentMethod.card,
          onTap: () => _showCardDetailsDialog(),
        ),
        _buildPaymentMethodTile(
          'Cash on Delivery',
          Icons.money,
          PaymentMethod.cash,
        ),
      ],
    );
  }

  Future<void> _showCardDetailsDialog() async {
    await showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async {
            // Allow back button to work
            return true;
          },
          child: Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Add Card Details',
                          style: Custom_Textstyle.title(
                            color: Colors.black,
                            fontweight: FontWeight.bold,
                            fontsize: 16.0,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () =>
                              Navigator.of(context, rootNavigator: true).pop(),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: _buildCardDetailsForm(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCardDetailsForm() {
    return Container(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TextField(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
              labelText: 'Card Number',
              border: OutlineInputBorder(),
              hintText: '1234 5678 9012 3456',
              prefixIcon: Icon(Icons.credit_card),
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
              labelText: 'Cardholder Name',
              border: OutlineInputBorder(),
              hintText: 'John Doe',
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelText: 'Expiry Date',
                    border: OutlineInputBorder(),
                    hintText: 'MM/YY',
                  ),
                  keyboardType: TextInputType.datetime,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    labelText: 'CVV',
                    border: OutlineInputBorder(),
                    hintText: '123',
                  ),
                  keyboardType: TextInputType.number,
                  obscureText: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Postal Code',
              border: OutlineInputBorder(),
              hintText: '12345',
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                // First pop the dialog
                if (Provider.of<CartProvider>(
                  context,
                  listen: false,
                ).items.isEmpty) {
                  Navigator.of(context, rootNavigator: true).pop();
                  // Show success message
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Card Saved Successfully',
                        style: Custom_Textstyle.title(
                          color: Colors.white,
                          fontweight: FontWeight.normal,
                          fontsize: 14.0,
                        ),
                      ),
                      duration: const Duration(seconds: 1),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF184D2E),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Save Card',
                style: Custom_Textstyle.title(
                  color: Colors.white,
                  fontweight: FontWeight.bold,
                  fontsize: 14.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodTile(
    String title,
    IconData icon,
    PaymentMethod method, {
    VoidCallback? onTap,
  }) {
    final isSelected = _selectedPaymentMethod == method;
    return Card(
      color: Colors.white,
      elevation: 5,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected ? const Color(0xFF184D2E) : Colors.grey.shade300,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: ListTile(
        leading: Icon(icon, color: isSelected ? const Color(0xFF184D2E) : null),
        title: Text(title),
        titleTextStyle: Custom_Textstyle.bodyXSmall(
          color: isSelected ? const Color(0xFF184D2E) : Colors.black,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        trailing: isSelected
            ? const Icon(Icons.check_circle, color: Color(0xFF184D2E))
            : null,
        onTap: () {
          setState(() => _selectedPaymentMethod = method);
          onTap?.call();
        },
      ),
    );
  }

  Widget _buildOrderSummary() {
    return Consumer<CartProvider>(
      builder: (context, cartProvider, _) {
        final items = cartProvider.items;
        final subtotal = cartProvider.itemsTotal;
        const double deliveryFee = 0.0; // Free delivery as per cart screen
        final discount = 0.0; // You can add promo code logic here if needed
        final total = (subtotal + deliveryFee - discount).clamp(
          0,
          double.maxFinite,
        );

        return Card(
          color: Colors.white,
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Order Items',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ...items
                    .map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.asset(
                                item.image,
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      if (item.kitchenName != null &&
                                          item.kitchenName!.isNotEmpty)
                                        Text(
                                          'By ${item.kitchenName!}',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey[600],
                                            fontStyle: FontStyle.italic,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${item.qty} x ₹${item.price}',
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '₹${item.price * item.qty}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
                const Divider(height: 24),
                _buildOrderSummaryRow('Chilly Chicken', '₹$subtotal'),
                _buildOrderSummaryRow('GST on Food (5%)', '₹$subtotal'),
                _buildOrderSummaryRow('Plateform Fee', '₹$subtotal'),
                _buildOrderSummaryRow(
                  'GST on Platform Fee (18%)',
                  '₹$subtotal',
                ),
                _buildOrderSummaryRow(
                  'Payment Processing Fee (Razorpzy 2%)',
                  '₹$subtotal',
                ),

                const SizedBox(height: 8),
                _buildOrderSummaryRow(
                  'Delivery Fee',
                  'Free',
                  valueColor: Custom_Color.primaryColor,
                ),
                if (discount > 0) ...[
                  const SizedBox(height: 8),
                  _buildOrderSummaryRow(
                    'Discount',
                    '-₹$discount',
                    valueColor: Colors.red,
                  ),
                ],
                const Divider(height: 24),
                _buildOrderSummaryRow(
                  'Total Amount',
                  '₹${total.toStringAsFixed(2)}',
                  isBold: true,
                  textColor: const Color(0xFF184D2E),
                  big: true,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOrderSummaryRow(
    String label,
    String value, {
    bool isBold = false,
    bool big = false,
    Color? textColor,
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: big ? 16 : 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: textColor ?? Colors.black87,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: big ? 18 : 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: valueColor ?? textColor ?? Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showSuccessBottomSheet() async {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.6,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 200,
                  height: 200,
                  child: Lottie.asset(
                    'assets/animations/success.json',
                    fit: BoxFit.contain,
                    repeat: false,
                  ),
                ),
                Text(
                  'Payment Completed Successfully!',
                  style: Custom_Textstyle.title(
                    color: const Color(0xFF184D2E),
                    fontweight: FontWeight.bold,
                    fontsize: 16.0,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.0),
                  child: Text(
                    'Your order has been placed successfully. You will receive a confirmation soon.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
                // const SizedBox(height: 32),
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 24.0),
                //   child: ElevatedButton(
                //     onPressed: () {
                //       Navigator.pop(context);
                //       context.go(AppRoutes.delivery);
                //     },
                //     style: ElevatedButton.styleFrom(
                //       backgroundColor: const Color(0xFF184D2E),
                //       padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                //       shape: RoundedRectangleBorder(
                //         borderRadius: BorderRadius.circular(12),
                //       ),
                //       minimumSize: const Size(double.infinity, 50),
                //     ),
                //     child: const Text(
                //       'Track Order',
                //       style: TextStyle(
                //         fontSize: 16,
                //         fontWeight: FontWeight.bold,
                //         color: Colors.white,
                //       ),
                //     ),
                //   ),
                // ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 50,
                  width: 200,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF184D2E),
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 32,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/mainscreen',
                        (route) => false, // This removes all previous routes
                      );
                    },
                    child: Text(
                      'Back to Home',
                      style: Custom_Textstyle.title(
                        color: Colors.white,
                        fontweight: FontWeight.bold,
                        fontsize: 14.0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCheckoutButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () async {
          // Show loading indicator
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF184D2E)),
                ),
              );
            },
          );

          // Simulate payment processing
          await Future.delayed(const Duration(seconds: 2));

          // Close loading dialog
          if (mounted) {
            Navigator.of(context).pop();
            // Show success bottom sheet
            await _showSuccessBottomSheet();
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF184D2E),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          'Proceed to Checkout',
          style: Custom_Textstyle.title(
            color: Colors.white,
            fontweight: FontWeight.bold,
            fontsize: 14.0,
          ),
        ),
      ),
    );
  }
}

enum PaymentMethod { card, netBanking, upi, wallet, cod, cash }
