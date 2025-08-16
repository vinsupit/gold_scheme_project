
import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/report/data/GetCustomizedReportResponse.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../../const.dart';

class CustomizeReport extends StatefulWidget {
  final TextEditingController customerCodeController;
  const CustomizeReport({Key? key, required this.customerCodeController}) : super(key: key);

  @override
  State<CustomizeReport> createState() => _CustomizeReportState();
}

class _CustomizeReportState extends State<CustomizeReport> {
  late Future<List<GetCustomizedReportResponse>> _customizePayments;

  @override
  void initState() {
    super.initState();
    _customizePayments = fetchCustomizedPayments();
  }

  Future<List<GetCustomizedReportResponse>> fetchCustomizedPayments() async {
    final customerCode = widget.customerCodeController.text;
    final url = '$baseUrl/getcustomizeddata/$customerCode';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final List<dynamic> responseData = json.decode(response.body);
      debugPrint('Get Customize Payments API Success');
      return responseData.map((json) => GetCustomizedReportResponse.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load customize payments');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBarDesign(
          onTap:(){
            Navigator.pop(context);
          },
        ),
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          physics: const ScrollPhysics(),
          child: FutureBuilder<List<GetCustomizedReportResponse>>(
            future: _customizePayments,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
              } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                // Assuming the first item contains the customer details
                var firstPayment = snapshot.data!.first;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Cust ID   -    ', style: TextStyle(fontWeight: FontWeight.w400, fontSize: 23, color: Colors.black, fontFamily: 'Montserrat',)),
                            Text('Name     -    ', style: TextStyle(fontWeight: FontWeight.w400, fontSize: 23, color: Colors.black, fontFamily: 'Montserrat',)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${firstPayment.cusId}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 23, color: Colors.black, fontFamily: 'Montserrat',)),
                            Text('${firstPayment.customerName}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 23, color: Colors.black, fontFamily: 'Montserrat',)),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(height: 20,),
                    const Padding(
                      padding: EdgeInsets.only(left: 10, right: 10),
                      child: SizedBox(
                          width: 450,
                          child: Divider(
                            thickness: 3,
                            color: Color(0xFFFF9300),
                          )),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: buildDataTable(snapshot.data!),
                    )
                  ],
                );
              } else {
                return const Center(child: Text('No data found.',style:TextStyle(fontWeight: FontWeight.w600, fontSize: 18, color: Colors.black, fontFamily: 'Montserrat',)));
              }
            },
          ),
        ),
      ),
    );
  }

  Widget buildDataTable(List<GetCustomizedReportResponse> customizePayments) {
    const headerTextStyle = TextStyle(fontWeight: FontWeight.w600, fontSize: 18, color: Colors.white, fontFamily: 'Montserrat',);
    const dataTextStyle = TextStyle(fontWeight: FontWeight.w600, fontSize: 18, color: Colors.black, fontFamily: 'Montserrat',);
    List<DataColumn> columns = [
      DataColumn(label: Text('Due Date', style: headerTextStyle)),
      DataColumn(label: Text('Paid Date', style: headerTextStyle)),
      DataColumn(label: Text('Scheme Amount', style: headerTextStyle)),
      DataColumn(label: Text('Paid Amount', style: headerTextStyle)),
      DataColumn(label: Text('Gold Rate', style: headerTextStyle)),
      DataColumn(label: Text('Gram', style: headerTextStyle)),
      DataColumn(label: Text('Total Weight', style: headerTextStyle)),
    ];

    List<DataRow> rows = [];
    double totalWeight = 0;

    for (var payment in customizePayments) {
      String dateTimeString = '${payment.createdAt}';
      String dateString = dateTimeString.substring(0, 10);
      double? weight;
      if (payment.paidAmount != null && payment.rate != null && payment.rate != 0) {
        weight = payment.paidAmount! / payment.rate!;
        totalWeight += weight;
      }
      rows.add(DataRow(cells: [
        DataCell(Text(payment.payDate ?? '--', style: dataTextStyle)),
        DataCell(Text(dateString ?? '--', style: dataTextStyle)),
        DataCell(Text('${payment.schemeAmount ?? '--'}', style: dataTextStyle)),
        DataCell(Text('${payment.paidAmount ?? '--'}', style: dataTextStyle)),
        DataCell(Text('${payment.rate ?? '--'}', style: dataTextStyle)),
        DataCell(Text('${payment.gram ?? '--'}g', style: dataTextStyle)),
        DataCell(Text(weight != null ?' ${weight.toStringAsFixed(2)}g' : '--', style: dataTextStyle)),
      ]));
    }
    rows.add(
      DataRow(cells: [
        DataCell(Text('', style: dataTextStyle)),
        DataCell(Text('', style: dataTextStyle)),
        DataCell(Text('', style: dataTextStyle)),
        DataCell(Text('', style: dataTextStyle)),
        DataCell(Text('', style: dataTextStyle)),
        DataCell(Text('Total', style: dataTextStyle)),
        DataCell(Text('${totalWeight.toStringAsFixed(2)}g', style: dataTextStyle)),
      ]),
    );

    return DataTable(
      columnSpacing: 35,
      headingRowColor: MaterialStateColor.resolveWith((states) => const Color(0xFFFF9300)),
      columns: columns,
      rows: rows,
    );
  }
}
