import 'package:flutter/material.dart';
import 'package:goalarz/features/user/search/widgets/custom_card_search.dart';

class SearchingScreen extends StatelessWidget {
  const SearchingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffafafa),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back_ios),
                  ),
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        suffixIcon: Icon(Icons.close, color: Colors.grey),
                        hintText: "Search Field",
                        hintStyle: TextStyle(color: Colors.grey),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey[400]!),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey[400]!),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Divider(color: Colors.white24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Text(
                    "Sored by",
                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Nearest  >"),
                  )
                  )
                ],
              ),
              SizedBox(height: 10,),
              CustomCardSearch(
                imgPath: 'assets/images/elnasr.png',
                club: 'El Nasr Sporting Club',
                location: '5 Al-Montazah Road, Smouha District', onTap: () {  },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
