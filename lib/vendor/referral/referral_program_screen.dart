import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../style/cus_color.dart';
import '../../style/cus_textstyle.dart';
import '../../widget/appbar/parcel_appbar.dart';

// Global key for navigation
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class ReferralProgramScreen extends StatelessWidget {
  const ReferralProgramScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ParcelAppbar(
        title: 'Reference',
        leadingIcon: (Icons.arrow_back_ios_new),
        onLeadingPressed: () {
          Navigator.pushReplacementNamed(context, '/mainscreen');
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Text(
              'Referral Program',
              style: Custom_Textstyle.bodySmall(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Share your traveling information with others and earn money when they join and use our service.',
              style: Custom_Textstyle.bodyXSmall(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),

            // Android Referral Link
            Text(
              'Android Referral Link',
              style: Custom_Textstyle.bodyXSmall(
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            _buildReferralLinkField('XYZ12345.android.abc.com', context),

            const SizedBox(height: 24),

            // iOS Referral Link
            Text(
              'IOS Referral Link',
              style: Custom_Textstyle.bodyXSmall(
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            _buildReferralLinkField('XYZ12345.apple.abc.com', context),

            const SizedBox(height: 32),

            // Dashboard Cards
            Row(
              children: [
                Expanded(
                  child: _buildDashboardCard(
                    title: 'Dashboard',
                    value: '15',
                    subtitle: 'Referrals Completed',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Coming soon'),duration: Duration(seconds: 2),),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildDashboardCard(
                    title: 'Delivery From Referral',
                    value: '200',
                    subtitle: 'Earnings From Referrals',
                    isEarnings: true,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Coming soon'),duration: Duration(seconds: 2),),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Program Details
            _buildProgramDetail(
              '₹10 per referral, if user registers and buys food (One time).',
            ),
            const SizedBox(height: 12),
            _buildProgramDetail(
              '₹50 per referral if user registers and makes his first sale.',
            ),
            const SizedBox(height: 12),
            _buildProgramDetail(
              'These amounts will accumulate and you can redeem as food vouchers',
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implement history functionality
        },
        backgroundColor: Custom_Color.primaryColor,
        child: const Icon(Icons.history, color: Colors.white),
      ),
    );
  }

  Widget _buildReferralLinkField(String link, BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Text(
                link,
                style: Custom_Textstyle.bodySmall(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: Custom_Color.primaryColor,
              borderRadius: const BorderRadius.horizontal(
                right: Radius.circular(8),
              ),
            ),
            child: IconButton(
              icon: const Icon(Icons.copy, color: Colors.white, size: 20),
              onPressed: () {
                Clipboard.setData(ClipboardData(text: link));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Link copied to clipboard')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardCard({
    required String title,
    required String value,
    required String subtitle,
    bool isEarnings = false,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Custom_Textstyle.labelMedium(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  value,
                  style: Custom_Textstyle.bodySmall(
                    color: Custom_Color.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (isEarnings) ...[
                  const SizedBox(width: 4),
                  Text(
                    'Tokens',
                    style: Custom_Textstyle.caption(
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: Custom_Textstyle.caption(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgramDetail(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 4, right: 8),
          child: Icon(Icons.circle, size: 8, color: Colors.grey),
        ),
        Expanded(
          child: Text(
            text,
            style: Custom_Textstyle.caption(
              color: Colors.grey.shade600,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

// Add this to your app's navigation system
// Example in your route manager:
// case AppRoutes.referralProgram:
//   return MaterialPageRoute(builder: (_) => const ReferralProgramScreen());
