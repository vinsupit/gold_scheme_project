import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../data/GetMySchemeData.dart';

class ProfileSubPage extends StatefulWidget {
  final String? mobileNumber;

  const ProfileSubPage({Key? key, this.mobileNumber}) : super(key: key);

  @override
  State<ProfileSubPage> createState() => _ProfileSubPageState();
}

class _ProfileSubPageState extends State<ProfileSubPage> {

  late Future<List<GetProfilePageResponse>?> futureData;

  final headerTextStyle = const TextStyle(
      fontWeight: FontWeight.w600, fontSize: 18,
      color: Colors.white,fontFamily: 'Montserrat');
  final dataTextStyle = const TextStyle(
      fontWeight: FontWeight.w400, fontSize: 18,
      color: Colors.black,fontFamily: 'Montserrat');

  @override
  void initState() {
    super.initState();
    futureData = fetchData();
  }
  
  Future<List<GetProfilePageResponse>?> fetchData() async {
    String phoneNumber= widget.mobileNumber.toString();
    debugPrint('phoneNumber : ${ widget.mobileNumber.toString()}');
    String cId= ShopNamePage.id.toString();
    try {
      String url = '$baseUrl/getusercode?phone=$phoneNumber&company_id=$cId';
      http.Response response = await http.post(
        Uri.parse(url),
      );
      if (response.statusCode == 200) {
        debugPrint('details success');
        var jsonResponse = jsonDecode(response.body);
        debugPrint('JsonData:$jsonResponse');
        if (jsonResponse is List) {
          return jsonResponse.map<GetProfilePageResponse>((item) => GetProfilePageResponse.fromJson(item)).toList();
        } else {
          return [GetProfilePageResponse.fromJson(jsonResponse)];
        }
      } else {
        debugPrint('Failed with status code: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      debugPrint('Exception caught: $e');
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBarDesign(onTap: () { Navigator.pop(context); },),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 30,),
              const Text('Customer Details',style: TextStyle(
                  fontSize: 25,fontWeight: FontWeight.w600,fontFamily: 'Montserrat'
              ),)  ,
              const SizedBox(height: 30,),
              SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: FutureBuilder<List<GetProfilePageResponse>?>(
                  future: futureData,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasData) {
                      final List<GetProfilePageResponse>? data = snapshot.data;
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          // border: TableBorder.all(width: 1),
                          headingRowColor: MaterialStateColor.resolveWith((states) => const Color(0xFFFF9300)),
                          columns: [
                            DataColumn(label: Text('Customer Name',style: headerTextStyle)),
                            DataColumn(label: Text('Scheme Type',style: headerTextStyle)),
                            DataColumn(label: Text('Phone',style: headerTextStyle)),
                            DataColumn(label: Text('Customer Code',style: headerTextStyle)),
                          ],
                          rows: data!.map((item) {
                            return DataRow(cells: [
                              DataCell(Center(child: Text(item.customerName ?? 'No Name',style: dataTextStyle))),
                              DataCell(
                                Center(
                                  child: Text(
                                    item.schemeType == 1 ? 'Fixed' : 'Customized', // Display 'Fixed' for 1 and 'Installment' for 2
                                    style: dataTextStyle,
                                  ),
                                ),
                              ),
                              DataCell(Center(child: Text(item.phone.toString(),style: dataTextStyle))),
                              DataCell(Center(child: Text(item.customerCode ?? 'No Code',style: dataTextStyle))),
                            ]);
                          }).toList(),
                        ),
                      );
                    } else if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}');
                    } else {
                      return const Text('No data available');
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

