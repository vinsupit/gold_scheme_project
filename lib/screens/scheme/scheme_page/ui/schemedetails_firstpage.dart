import 'dart:convert';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/scheme/terms_and_condition/ui/terms_and_conditions_page.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/scheme/scheme_page/data/GetSchemeData.dart';
import 'package:gold_scheme_project/screens/scheme/scheme_page/ui/scheme_card_design.dart';
class SchemePage extends StatefulWidget {
  const SchemePage({super.key});

  @override
  State<SchemePage> createState() => _SchemePageState();
}

class _SchemePageState extends State<SchemePage> {
  bool press = false;


  Future<List<GetSchemeData>> getSchemes() async {
    final response = await http.post(Uri.parse(
        '$baseUrl/getscheme/${ShopNamePage.id}'));
    if (response.statusCode == 200) {
      List<dynamic> responseData = json.decode(response.body);
      return responseData.map((data) => GetSchemeData.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load scheme data');
    }
  }
  @override
  void initState() {
    getSchemes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 10, right: 10.0, top: 20.0),
                child: Text(
                  'Golden Scheme Details: \nJoin Now!',
                  style: TextStyle(
                    fontSize: 21,
                    decoration: TextDecoration.underline,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2B2B2B),
                  ),
                ),
              ),
              // const Padding(
              //   padding: EdgeInsets.only(left: 10, right: 10.0),
              //   child: Text(
              //     'Join Now!',
              //     style: TextStyle(
              //       fontSize: 25,
              //       decoration: TextDecoration.underline,
              //       fontFamily: 'Montserrat',
              //       fontWeight: FontWeight.w600,
              //       color: Color(0xFF2B2B2B),
              //     ),
              //   ),
              // ),
              FutureBuilder<List<GetSchemeData>>(
                future: getSchemes(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Text('Error: ${snapshot.error}');
                  } else {
                    List<GetSchemeData> schemeData = snapshot.data ?? [];
                    return SizedBox(
                      width: 400,
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: schemeData.length,
                        itemBuilder: (context, index) {
                          return SchemeCardDesign(
                            text: schemeData[index].plan ?? '',
                            duration: schemeData[index].planDuration?.toString() ?? '',
                            amount: schemeData[index].schemeAmount?.toString() ?? '',
                            schemeId: int.tryParse(schemeData[index].id?.toString() ?? '') ?? 0,
                            fixedonTap: (){
                              setState(() {
                                press = false;
                              });
                              schemeData[index].id;
                              debugPrint('fixedonTap : ${ schemeData[index].id}');
                              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  TermsAndConditionsPage(schemeId: schemeData[index].id,schemeAmount: schemeData[index].schemeAmount.toString(),)));
                            },
                            customizedonTap: (){
                              setState(() {
                                press = true;
                              });
                              schemeData[index].id;
                              Navigator.of(context).push(MaterialPageRoute(builder:
                                  (context)=>  TermsAndConditionsPage(press: press,schemeId: schemeData[index].id,schemeAmount: schemeData[index].schemeAmount.toString(),)));
                            },
                          );
                        },
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}