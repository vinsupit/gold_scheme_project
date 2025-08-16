import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/aboutshop/ui/about_shop_page.dart';
import 'package:gold_scheme_project/screens/my_scheme/ui/my_scheme_page.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
import '../change_mpin/ui/change_mapincustomer_page.dart';
import '../report/ui/report_phone_verify.dart';

class DrawerPage extends StatefulWidget {
  const DrawerPage({super.key});

  @override
  State<DrawerPage> createState() => _DrawerPageState();
}

class _DrawerPageState extends State<DrawerPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      color: const Color(0XFF8F8F8F),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 30.0, left: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  height: 60.0,
                  width: 60,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    // backgroundImage: AssetImage('images/bishallmark.png'),
                    child: Image.network(
                      ShopNamePage.img ?? "",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Column(
                  children: [
                    Text(
                      '${ShopNamePage.shopName}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(
                      width: 50,
                      child: Divider(
                        thickness: 2,
                        color: Color(0XFFFF9300),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  width: 20,
                ),
                InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Image.asset(
                      'images/menu.png',
                      height: 35,
                    ))
              ],
            ),
          ),
          const SizedBox(
            height: 30.0,
          ),
          Expanded(
            child: Container(
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                  color: Color(0XFFF0F5FE),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50),
                      topRight: Radius.circular(50))),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 30, left: 40),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => const AboutShopPage()));
                          },
                          child: const Row(
                            children: [
                              Icon(
                                Icons.home_outlined,
                                size: 27,
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              Text(
                                'About us',
                                style: TextStyle(
                                    fontSize: 19.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0XFFFF9300),
                                    fontFamily: 'Montserrat'),
                              )
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 30.0,
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => const MobileNumPage()));
                          },
                          child: const Row(
                            children: [
                              Icon(
                                Icons.star_border_outlined,
                                size: 25,
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              Text(
                                'My Scheme / Code',
                                style: TextStyle(
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0XFFFF9300),
                                    fontFamily: 'Montserrat'),
                              )
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 30.0,
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) =>
                                    const ReportPhoneNumber()));
                          },
                          child: const Row(
                            children: [
                              Icon(
                                Icons.report_outlined,
                                size: 25,
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              Text(
                                'View Report',
                                style: TextStyle(
                                    fontSize: 19.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0XFFFF9300),
                                    fontFamily: 'Montserrat'),
                              )
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 30.0,
                        ),
                        InkWell(
                          onTap: () {
                            //Navigator.pop(context);
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => const PinPage()));
                          },
                          child: const Row(
                            children: [
                              Icon(
                                Icons.key_outlined,
                                size: 25,
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              Text(
                                'Change MPin',
                                style: TextStyle(
                                    fontSize: 19.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0XFFFF9300),
                                    fontFamily: 'Montserrat'),
                              )
                            ],
                          ),
                        ),
                        // Spacer(),
                        const SizedBox(
                          height: 150,
                        ),
                        const Padding(
                          padding: EdgeInsets.only(right: 30),
                          child: Center(
                            child: Text(
                              'Privacy Policy',
                              style: TextStyle(
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Montserrat'),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        const Padding(
                          padding: EdgeInsets.only(right: 30),
                          child: Text(
                            'Refund Policy',
                            style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Montserrat'),
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        const Padding(
                          padding: EdgeInsets.only(right: 30),
                          child: Text(
                            'Terms and Conditions',
                            style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Montserrat'),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Spacer(),
        ],
      ),
    );
  }
}
