import 'package:flutter/material.dart';
import 'package:parcel_app/widget/appbar/parcel_appbar.dart';

class EarningsTile extends StatelessWidget {
  final String title;
  final String value;
  const EarningsTile({required this.title, required this.value, Key? key})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }
}

class TransactionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final Color amountColor;
  const TransactionTile({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.amountColor,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
      trailing: Text(
        amount,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: amountColor,
          fontSize: 16,
        ),
      ),
    );
  }
}

class WalletScreen extends StatelessWidget {
  const WalletScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ParcelAppbar(
        title: 'Wallet',
        leadingIcon: (Icons.arrow_back_ios_new),
        onLeadingPressed: () {
          Navigator.pushReplacementNamed(context, '/mainscreen');
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Text(
              'Available Balance',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text(
                  '₹ 12,540.00',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.info_outline, size: 18, color: Colors.grey),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              'Last updated: Today at 11:32 AM',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 236, 135, 11),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'Withdraw Funds',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                EarningsTile(title: "Today's Earnings", value: '₹ 740'),
                EarningsTile(title: 'This Week', value: '₹ 4,120'),
                EarningsTile(title: 'Total Earned', value: '₹ 1,25,340'),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Past Transactions',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                children: [
                  TransactionTile(
                    title: 'Order #8452',
                    subtitle: 'Completed – Jan 15, 4:32 PM',
                    amount: '+ ₹ 180',
                    amountColor: Colors.green,
                  ),
                  TransactionTile(
                    title: 'Razorpay Charges',
                    subtitle: 'Payout',
                    amount: '- ₹ 5',
                    amountColor: Colors.red,
                  ),
                  TransactionTile(
                    title: 'Withdrawal to Bank',
                    subtitle: 'Order',
                    amount: '- ₹ 2,000',
                    amountColor: Colors.red,
                  ),
                  TransactionTile(
                    title: 'Order #8451',
                    subtitle: 'Completed – Jan 15, 4:12 PM',
                    amount: '+ ₹ 240',
                    amountColor: Colors.green,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
