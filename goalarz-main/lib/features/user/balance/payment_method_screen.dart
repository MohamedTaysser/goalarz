import 'package:flutter/material.dart';
import 'package:goalarz/features/user/balance/payment_with_screen1.dart';
import 'package:goalarz/features/user/balance/payment_with_screen2.dart';
import 'package:goalarz/features/user/balance/recharge_wallet_screen.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  List listMethod = [
    CustomMethod(
      title: 'Master Card',
      page: PaymentWithScreen1(title: 'Master Card'),
    ),
    CustomMethod(
      title: 'Visa',
      page: PaymentWithScreen1(title: 'Visa'),
    ),
    CustomMethod(
      title: 'Fawry',
      page: PaymentWithScreen1(title: 'Fawry'),
    ),
    CustomMethod(
      title: 'Etisalat Cash',
      page: PaymentWithScreen2(title: 'Etisalat Cash'),
    ),
    CustomMethod(
      title: 'Vodafone Cash',
      page: PaymentWithScreen2(title: 'Vodafone Cash'),
    ),
    CustomMethod(
      title: 'Orange Cash',
      page: PaymentWithScreen2(title: 'Orange Cash'),
    ),
    CustomMethod(
      title: 'WE Pay',
      page: PaymentWithScreen2(title: 'WE Pay'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAFA),
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => RechargeWalletScreen()),
            );
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Payment Methods:",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 7),
              Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) => listMethod[index],
                  separatorBuilder: (context, index) => SizedBox(height: 15),
                  itemCount: listMethod.length,
                ),
              ),

              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFFFAFAFA),
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: MaterialButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RechargeWalletScreen(),
                      ),
                    );
                  },
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "Back",
                    style: TextStyle(
                      color: Colors.black, // لون النص
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomMethod extends StatelessWidget {
  const CustomMethod({super.key, required this.title, required this.page});

  final String title;
  final Widget page;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[400]!),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image(image: AssetImage("assets/images/$title.png"), height: 25),
              SizedBox(width: 5),
              Text(
                title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
