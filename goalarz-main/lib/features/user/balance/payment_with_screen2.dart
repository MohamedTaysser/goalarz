import 'package:flutter/material.dart';
import 'package:goalarz/features/user/balance/wallet_recharge_screen.dart';

class PaymentWithScreen2 extends StatelessWidget {
  const PaymentWithScreen2({super.key, required this.title});
final String title;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Center(
            child: Column(
              spacing: 5,
              children: [
                Text("Payment with:",style: TextStyle(fontSize: 17,fontWeight: FontWeight.w700),),
                SizedBox(height: 3,),
                Image(image: AssetImage("assets/images/$title.png"), height: 45),
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("PIN Number:",style: TextStyle(fontSize: 14),),
                    Text("(We Pay App Data)",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 14),),
                  ],
                ),
                SizedBox(height: 3,),
                TextFormField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[400]!),
                    ),
                    focusedBorder:  OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[400]!),
                    ),
                    hintText: "xxx-xxx",
                    hintStyle: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey,
                    ),
                  ),
                ),
                SizedBox(height: 5,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Mobile Number:",style: TextStyle(fontSize: 14),),
                    Text("(Goalarz App Data)",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 14),),
                  ],
                ),
                SizedBox(height: 3,),
                TextFormField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[400]!),
                    ),
                    focusedBorder:  OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[400]!),
                    ),
                    hintText: "xxx-xxx",
                    hintStyle: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey,
                    ),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * .04),
                Expanded(child: Divider(color: Colors.grey[300]!,)),
                SizedBox(height: MediaQuery.of(context).size.height * .04),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xFF07F26D),
                    border: Border.all(color: Color(0xFF07F26D)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: MaterialButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => WalletRechargeScreen(),),);
                    },
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "Recharge",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xFFFAFAFA),
                    border: Border.all(color: Colors.grey), // لون الخلفية
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: MaterialButton(
                    onPressed: () {
                      Navigator.pop(context);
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
      ),
    );
  }
}
