import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/background/background_page.dart';
import 'package:gold_scheme_project/screens/bottom_navbar/bottom_navbar_page.dart';
import 'package:gold_scheme_project/screens/shopName/api/api_services.dart';
import 'package:gold_scheme_project/screens/shopName/data/GetShopNameData.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_item.dart';

class ShopNamePage extends StatefulWidget {
  static int? id;
  static String? shopName;
  static String? img;
final int? selectedOption;

const ShopNamePage({Key? key, this.selectedOption}) : super(key: key);

  @override
  State<ShopNamePage> createState() => _ShopNamePageState();
}

class _ShopNamePageState extends State<ShopNamePage> {
  late ShopApiMethod shopApiMethod;
 @override
  void initState() {
    shopApiMethod=ShopApiMethod(selectedOption : widget.selectedOption);
    super.initState();
  }

  final List<String> _add = [
    'Address: fnfjk',
    'Address: hgggg',
    'Address: ertte',
    'Address: qrere',
    'Address: werwq',
  ];
  final List<String> _image = [
    'images/g1.png',
    'images/g2.png',
    'images/g3.png',
    'images/g4.png',
    'images/g5.png',
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body:
        FutureBuilder<List<GetShopName>>(
          future: shopApiMethod.getShopName(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (snapshot.hasData) {
              final shopNames = snapshot.data!;
              if (shopNames.isNotEmpty) {
                return
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    child: Background(
                      icon: InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Column(
                            children: [
                              Icon(
                                Icons.arrow_circle_left_outlined,
                                size: 30.0,
                                color: Colors.black54,
                              ),
                              Text(
                                'Back ',
                                style: TextStyle(
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                    fontFamily: 'Montserrat'
                                ),
                              )
                            ],
                          )),
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 20, right: 0, top: 140, bottom: 1),
                            child: RichText(
                              textAlign: TextAlign.center,
                              text: const TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Glamour Galore...',
                                    style: TextStyle(
                                      fontSize: 25.0,
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 25, right: 50, top: 200, bottom: 0),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Image.asset('images/diamond.png'),
                                const SizedBox(width: 8),
                                const Text(
                                  "Select Your Favourite Shop",
                                  style: TextStyle(
                                      fontSize: 19,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0XFF494949),
                                      fontFamily: 'Montserrat'
                                    // color: Colors.black54, // Text color
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 30,
                              right: 40,
                              top: 260,
                            ),
                            child: ListView.builder(
                              itemCount: shopNames.length,
                              itemBuilder: (BuildContext context, int index) {
                                return ShopNameItem(
                                  title: shopNames[index].item?.companyName ?? "",
                                  image: shopNames[index].imageUrl ?? "",
                                  onTap: () {
                                    ShopNamePage.shopName=shopNames[index].item?.companyName ?? "";
                                    ShopNamePage.id =shopNames[index].item?.id?.toInt();
                                    ShopNamePage.img= shopNames[index].imageUrl ?? " ";
                                    debugPrint('id : ${ShopNamePage.id}');
                                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const BottomNavigationBarExample()));
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
              } else {
                return const Center(
                    child: Text('No district data available'));
              }
            } else {
              return const Center(child: Text('No data available'));
            }
          },
        ),

      ),
    );
  }
}
