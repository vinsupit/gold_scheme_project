import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/wishlist/ui/wishist_card_design.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
class WishListPage extends StatefulWidget {
  const WishListPage({super.key});

  @override
  State<WishListPage> createState() => _WishListPageState();
}

class _WishListPageState extends State<WishListPage> {
  @override
  Widget build(BuildContext context) {
    return   SafeArea(
      child: Scaffold(
        appBar: AppBarDesign(
          onTap: (){
            Navigator.pop(context);
          },
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    WishlistCardDesign(
                      image: Image.asset(
                        'images/ring1.png',
                        width: 154,
                        height: 148,
                      ),
                      text: 'Engagement Ring',
                      color: Colors.red,
                    ),
                    WishlistCardDesign(
                      image: Image.asset(
                        'images/ring2.png',
                        width: 154,
                        height: 148,
                      ),
                      text: 'HandCrafted Ring',
                      color: Colors.red,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    WishlistCardDesign(
                      image: Image.asset(
                        'images/ring2.png',
                        width: 154,
                        height: 148,
                      ),
                      text: 'HandCrafted Ring',
                      color: Colors.red,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );


  }
}
