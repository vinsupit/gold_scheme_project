import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../../const.dart';
import '../../../widgets/appbar.dart';
import '../../select_location/ui/select_location_page.dart';
import '../../shopName/ui/shop_name_page.dart';
import '../data/GetAboutShopData.dart';
import '../widgets/about_shop_card_design.dart';

class AboutShopPage extends StatefulWidget {
  const AboutShopPage({Key? key}) : super(key: key);

  @override
  State<AboutShopPage> createState() => _AboutShopPageState();
}

class _AboutShopPageState extends State<AboutShopPage> {
  late Future<List<GetAboutResponseData>?> futureData;

  @override
  void initState() {
    super.initState();
    futureData = fetchCompanyDetails();
  }

  Future<List<GetAboutResponseData>?> fetchCompanyDetails() async {
    final cId = ShopNamePage.id.toString();
    final response = await http.post(Uri.parse('$baseUrl/getcompany/$cId'));
    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      if (jsonData is List) {
        return jsonData
            .map<GetAboutResponseData>(
                (item) => GetAboutResponseData.fromJson(item))
            .toList();
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar:  AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          toolbarHeight: 80,
          leading: Padding(
            padding: const EdgeInsets.only(top: 10),
            child:  IconButton(
              icon: const Icon(Icons.arrow_circle_left_outlined,size: 30,color: Colors.black54),
              onPressed: (){
                Navigator.pop(context);
              },
            ),
          ),
          title:  Padding(
            padding: const EdgeInsets.only( top: 15.0,left: 80),
            child: Center(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 0.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "${ShopNamePage.shopName}",
                              style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0XFFFF2121)),
                            ),
                            const SizedBox(
                              height: 7,
                            ),
                            Text(
                              '${LocationPage.location}',
                              style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0XFF666666)),
                            ),

                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 60,
                      ),
                      SizedBox(
                        height: 50.0,
                        width: 50,
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.white,
                          child:Image.network(
                            ShopNamePage.img ?? "",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        body: FutureBuilder<List<GetAboutResponseData>?>(
          future: futureData,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('No data available'));
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: snapshot.data!.map((companyDetails) {
                  return Column(
                    children: [
                      AboutShopCardDesign(
                        height: 360,
                        heading: 'Founder',
                        image: companyDetails.founderImageUrl,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            companyDetails.item?.founder ?? 'No Founder info',
                            style: const TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: Color(0XFF666666),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      AboutShopCardDesign(
                        height: 420,
                        heading: 'BIS Hallmark',
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            companyDetails.item?.bisHallmark ??
                                'No BIS Hallmark info',
                            style: const TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: Color(0XFF666666),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      AboutShopCardDesign(
                        height: 400,
                        heading: 'Quality Assurance',
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            companyDetails.item?.quality ??
                                'No Quality Assurance info',
                            style: const TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: Color(0XFF666666),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      AboutShopCardDesign(
                        height: 350,
                        heading: 'Collections',
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            companyDetails.item?.collections ??
                                'No Collections info',
                            style: const TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: Color(0XFF666666),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      AboutShopCardDesign(
                        height: 500,
                        heading: 'Contact Us',
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Contact Information:',
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0XFF666666),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'Email: ${companyDetails.item?.email ?? "--"}',
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: 18,
                                  color: Color(0XFF666666),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'Phone: ${companyDetails.item?.phoneNo ?? "--"}',
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: 18,
                                  color: Color(0XFF666666),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'Address: ${companyDetails.item?.address ?? "--"}',
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: 18,
                                  color: Color(0XFF666666),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'City: ${companyDetails.item?.city ?? "--"}',
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: 18,
                                  color: Color(0XFF666666),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'State: ${companyDetails.item?.state ?? "--"}',
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: 18,
                                  color: Color(0XFF666666),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                }).toList(),
              ),
            );
          },
        ),
      ),
    );
  }
}
