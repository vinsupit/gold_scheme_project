import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/report/ui/Report_page.dart';
import 'package:gold_scheme_project/screens/select_location/ui/select_location_page.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final double profileHeight = 150;
  final double coverHeight = 200;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(
                height: 30,
              ),
              Stack(children: [
                Padding(
                  padding:
                      const EdgeInsets.only(top: 60.0, left: 20.0, right: 20.0),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 5.0,
                    child: Container(
                      color: Colors.transparent,
                      width: 490,
                      height: 520,
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 60.0,
                          ),
                          const Text(
                            'Demo Name',
                            style: TextStyle(
                                fontSize: 25, fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 2),
                          const SizedBox(
                              width: 170,
                              child: Divider(
                                thickness: 2,
                                color: Colors.orange,
                              )),
                          const SizedBox(height: 20),
                          _buildContactOptions(
                              context: context,
                              title: '9876543210',
                              onTap: () {} // Adjust based on your layout needs
                              ),
                          _buildContactOptions(
                              context: context,
                              title: 'My Scheme',
                              onTap: () {}),
                          _buildContactOptions(
                              context: context,
                              title: 'View Report',
                              onTap: () {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) =>
                                         const ReportPage()));
                              }),
                          _buildContactOptions(
                              context: context,
                              title: 'Switch District',
                              onTap: () {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) =>
                                        const LocationPage()));
                              }),
                           const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ),
                // const Padding(
                //   padding: EdgeInsets.only(left:155),
                //   child: CircleAvatar(
                //     radius: 50,
                //     backgroundImage: AssetImage('images/boy.png'),
                //   ),
                // ),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactOptions({
    required BuildContext context,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(left: 10, right: 10, top: 20),
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: SizedBox(
        height: 45.0,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset('images/double arrow.png'),
                const SizedBox(width: 16),
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 18,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      color: Color(0XFF494949)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
