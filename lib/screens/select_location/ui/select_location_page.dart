import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/background/background_page.dart';
import 'package:gold_scheme_project/screens/select_location/api/api_services.dart';
import 'package:gold_scheme_project/screens/select_location/data/GetDistrictNameData.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';


class LocationPage extends StatefulWidget {
  static String? location;
  const LocationPage({super.key,});

  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {
  int? _selectedOption;
  DistrictNameApiMethod districtNameApiMethod=DistrictNameApiMethod();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
        ),
        extendBodyBehindAppBar: true,
        body:
        FutureBuilder<List<GetDistrictName>>(
          future: districtNameApiMethod.getDistrictName(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (snapshot.hasData) {
              final districtNames = snapshot.data!;
              if (districtNames.isNotEmpty) {
                return
                  Background(
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 35, right: 0, top: 160, bottom: 0),
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: 'Select Your  Location...',
                                style: TextStyle(
                                  fontSize: 25.0,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                  fontFamily: 'Montserrat'
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Padding(
                      //   padding: const EdgeInsets.only(
                      //       left: 35, right: 50, top: 220, bottom: 0),
                      //   child: Row(
                      //     mainAxisSize: MainAxisSize.min,
                      //     children: <Widget>[
                      //       Image.asset('images/location.jpg'),
                      //       const SizedBox(width: 8),
                      //       const Text(
                      //         "Find Your Spot",
                      //         style: TextStyle(
                      //           fontSize: 20,
                      //           fontWeight: FontWeight.w500,
                      //           color: Color(0XFF494949),
                      //             fontFamily: 'Montserrat'
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 45, right: 50, top: 240, bottom: 0),
                        child: ListView.builder(
                          itemCount: districtNames.length,
                          itemBuilder: (BuildContext context, int index) {
                            return Card.filled(
                              shadowColor: const Color(0XFFFFFFFF),
                              color: Colors.white,
                              elevation: 8,
                              margin: const EdgeInsets.all(3),
                              child: InkWell(
                                onTap: () {
                                  setState(() {
                                    _selectedOption =
                                        districtNames[index].id;
                                    LocationPage.location=districtNames[index].districtName;
                                    debugPrint('_selectedOption  $_selectedOption');
                                  });
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => ShopNamePage(
                                          selectedOption: _selectedOption,),
                                    ),
                                  );
                                },
                                child: ListTile(
                                  leading: Icon(Icons.location_on_outlined),
                                  title: Text(
                                    districtNames[index].districtName
                                        .toString(),
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0XFF000000),
                                        fontFamily: 'Montserrat'
                                    ),
                                  ),
                                  // leading: Radio<String>(
                                  //   value: districtNames[index].districtName!,
                                  //   groupValue: _selectedOption ?? '',
                                  //   onChanged: (String? value) {
                                  //     setState(() {
                                  //       _selectedOption = value;
                                  //     });
                                  //   },
                                  //   activeColor: Colors.orange,
                                  // ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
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
