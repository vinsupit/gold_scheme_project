import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/report/data/GetFixedPaymentReportResponse.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class FixedReport extends StatefulWidget {
  final TextEditingController customerCodeController;
  const FixedReport({Key? key, required this.customerCodeController}) : super(key: key);

  @override
  State<FixedReport> createState() => _FixedReportState();
}

class _FixedReportState extends State<FixedReport> {
  late Future<List<GetFixedReportResponse>> _fixedPayments;

  @override
  void initState() {
    super.initState();
    _fixedPayments = fetchFixedPayments();
  }

  Future<List<GetFixedReportResponse>> fetchFixedPayments() async {
    final customerCode = widget.customerCodeController.text;
    final url = '$baseUrl/getfixeddata/$customerCode';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final List<dynamic> responseData = json.decode(response.body);
      debugPrint('Get Fixed Payments API Success');
      return responseData.map((json) => GetFixedReportResponse.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load fixed payments');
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
          child: FutureBuilder<List<GetFixedReportResponse>>(
            future: _fixedPayments,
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
                            Text('${firstPayment.cusName}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 23, color: Colors.black, fontFamily: 'Montserrat',)),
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

  Widget buildDataTable(List<GetFixedReportResponse> fixedPayments) {
    const headerTextStyle = TextStyle(fontWeight: FontWeight.w600, fontSize: 18, color: Colors.white, fontFamily: 'Montserrat',);
    const dataTextStyle = TextStyle(fontWeight: FontWeight.w600, fontSize: 18, color: Colors.black, fontFamily: 'Montserrat',);
    List<DataColumn> columns = [
      const DataColumn(label: Text('Due Date', style: headerTextStyle)),
      const DataColumn(label: Text('Paid Date', style: headerTextStyle)),
      const DataColumn(label: Text('Scheme Amount', style: headerTextStyle)),
      const DataColumn(label: Text('Scheme Type', style: headerTextStyle)),
      const DataColumn(label: Text('Paid Amount', style: headerTextStyle)),
      const DataColumn(label: Text('Gold Rate', style: headerTextStyle)),
      const DataColumn(label: Text('Duration', style: headerTextStyle)),
      const DataColumn(label: Text('Gram', style: headerTextStyle)),
      const DataColumn(label: Text('Total Weight', style: headerTextStyle)),
    ];

    List<DataRow> rows = [];
    double totalWeight = 0;


    for (var payment in fixedPayments) {
      String dateTimeString = '${payment.createdAt}';
      String dateString = dateTimeString.substring(0, 10);
      double? weight;
      if (payment.paidAmount != null && payment.rate != null && payment.rate != 0) {
        weight = payment.paidAmount! / payment.rate!;
        totalWeight += weight;
      }
      rows.add(DataRow(cells: [
        DataCell(Text(payment.paidDate ?? '--', style: dataTextStyle)),
        DataCell(Text(dateString ?? '--', style: dataTextStyle)),
        DataCell(Text('${payment.schemeAmount ?? '--'}', style: dataTextStyle)),
        DataCell(
          Text(
            payment.fixedInstallment == 1 ? 'Fixed' : 'Installment', // Display 'Fixed' for 1 and 'Installment' for 2
            style: dataTextStyle,
          ),
        ),
        DataCell(Text('${payment.paidAmount ?? '--'}', style: dataTextStyle)),
        DataCell(Text('${payment.rate ?? '--'}', style: dataTextStyle)),
        DataCell(Text('${payment.duriationMonth ?? '--'}', style: dataTextStyle)),
        DataCell(Text('${payment.gram ?? '--'}g', style: dataTextStyle)),
        DataCell(Text(weight != null ? '${weight.toStringAsFixed(2)}g' : '--', style: dataTextStyle)),
      ]));
    }

    // Add the total row at the end
    rows.add(
      DataRow(cells: [
        const DataCell(Text('', style: dataTextStyle)),
        const DataCell(Text('', style: dataTextStyle)),
        const DataCell(Text('', style: dataTextStyle)),
        const DataCell(Text('', style: dataTextStyle)),
        const DataCell(Text('', style: dataTextStyle)),
        const DataCell(Text('', style: dataTextStyle)),
        const DataCell(Text('', style: dataTextStyle)),
        const DataCell(Text('Total', style: dataTextStyle)),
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
