import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/theme_app.dart';
import 'package:home_decore_app/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class CheckoutScreen extends StatelessWidget {
  CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ThemeApp.brownColorApp),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Checkout',
          style: TextStyle(
            color: ThemeApp.pinkColorApp,
            fontSize: 25.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(22.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("Shipping Address"),
            SizedBox(height: 12.h),
            _buildAddressCard(),
            SizedBox(height: 25.h),
            _buildSectionTitle("Order Summary"),
            SizedBox(height: 12.h),
            _buildOrderSummary(cartProvider),
            SizedBox(height: 25.h),
            _buildSectionTitle("Payment Method"),
            SizedBox(height: 12.h),
            _buildPaymentMethods(),
            SizedBox(height: 40.h),
            _buildPayNowBtn(context, cartProvider),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.bold,
        color: ThemeApp.brownColorApp,
      ),
    );
  }

  Widget _buildAddressCard() {
    return Container(
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: Color(0xFFFBECE8).withOpacity(0.5),
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Kathryn Murphy",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
          ),
          SizedBox(height: 5.h),
          Text(
            "2464 Royal Ln. Mesa, New Jersey 45463\n(302) 555-0107",
            style: TextStyle(color: Colors.grey, fontSize: 14.sp),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(CartProvider cart) {
    return Container(
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFFFBECE8)),
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Column(
        children: [
          ...cart.items.map((item) => Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("${item.furniture.name} x${item.quantity}", style: TextStyle(color: Colors.grey)),
                    Text("\$${(item.furniture.price * item.quantity).toStringAsFixed(2)}"),
                  ],
                ),
              )),
          Divider(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp)),
              Text("\$${cart.total.toStringAsFixed(2)}",
                  style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp, color: ThemeApp.pinkColorApp)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethods() {
    return Column(
      children: [
        _buildPaymentOption(Icons.money, "Cash on Delivery", true),
        _buildPaymentOption(Icons.payment, "Paypal", false),
        _buildPaymentOption(Icons.apple, "Apple Pay", false),
        _buildPaymentOption(Icons.credit_card, "Credit Card", false),
      ],
    );
  }

  Widget _buildPaymentOption(IconData icon, String label, bool isSelected) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: isSelected ? Color(0xFFFBECE8).withOpacity(0.3) : Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: isSelected ? ThemeApp.pinkColorApp : Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Icon(icon, color: isSelected ? ThemeApp.pinkColorApp : Colors.grey),
          SizedBox(width: 15.w),
          Text(label, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
          Spacer(),
          Icon(
            isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
            color: isSelected ? ThemeApp.pinkColorApp : Colors.grey,
          ),
        ],
      ),
    );
  }

  Widget _buildPayNowBtn(BuildContext context, CartProvider cart) {
    return SizedBox(
      width: double.infinity,
      height: 55.h,
      child: ElevatedButton(
        onPressed: () {
          // Success Feedback
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Order placed successfully!")),
          );
          cart.clearCart();
          Navigator.of(context).popUntil((route) => route.isFirst);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: ThemeApp.pinkColorApp,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.r),
          ),
          elevation: 0,
        ),
        child: Text(
          'Pay Now',
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
