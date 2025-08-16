// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:gold_scheme_project/const.dart';
// import 'package:gold_scheme_project/screens/payment/customized/ui/customized_page.dart';
// import 'package:gold_scheme_project/screens/payment/fixed/ui/fixed_page.dart';
// import 'package:gold_scheme_project/screens/payment/installment/ui/installment_page.dart';
// import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
// import 'package:gold_scheme_project/widgets/appbar.dart';
// import 'package:gold_scheme_project/widgets/material_button.dart';
// import 'package:http/http.dart' as http;
//
// import '../data/GetCustomerCustomizedSchemeData.dart';
// import '../data/GetCustomerFixedSchemeData.dart';
//
// class ViewCustomerScheme extends StatefulWidget {
//   final TextEditingController customerCodeController;
//   final TextEditingController txt1;
//   final int boxId;
//   final String pin;
//   const ViewCustomerScheme(
//       {super.key,
//         required this.customerCodeController,
//         required this.boxId,
//         required this.txt1, required this.pin});
//   @override
//   State<ViewCustomerScheme> createState() => _ViewCustomerSchemeState();
// }
//
// class _ViewCustomerSchemeState extends State<ViewCustomerScheme> {
//   num? id;
//   String? plan;
//   num? planDuration;
//   num? companyId;
//   num? schemeAmount;
//   bool _isLoading = false;
//   List<FixedPayments>? fixedPayments;
//   List<CustomizedPayments>? customizedPayments;
//
//   Future<void> getViewFixedScheme() async {
//     setState(() {
//       _isLoading = true;
//     });
//     try {
//       final customerCode = widget.customerCodeController.text;
//       http.Response response = await http
//           .post(Uri.parse('$baseUrl/fixedScheme?customer_code=$customerCode&company_id=${ShopNamePage.id.toString()}&mpin=${widget.pin}'));
//       if (response.statusCode == 200) {
//         debugPrint('view scheme api Success');
//         debugPrint('Response body: ${response.body}');
//         dynamic responseData = json.decode(response.body);
//
//         GetCustomerFixedSchemeData getCustomerSchemeData =
//         GetCustomerFixedSchemeData.fromJson(responseData);
//         setState(() {
//           id = getCustomerSchemeData.totalScheme!.id;
//           plan = getCustomerSchemeData.totalScheme!.plan;
//           planDuration = getCustomerSchemeData.totalScheme!.planDuration;
//           schemeAmount = getCustomerSchemeData.totalScheme!.schemeAmount;
//           companyId = getCustomerSchemeData.totalScheme!.companyId;
//           fixedPayments = getCustomerSchemeData.fixedPayments;
//           debugPrint('id:$plan');
//           debugPrint('id:$id');
//         });
//       } else {
//         debugPrint('Failed with status code: ${response.statusCode}');
//       }
//     } catch (e) {
//       debugPrint('Error: $e');
//     } finally {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }
//
//   Future<void> getViewCustomizedScheme() async {
//     setState(() {
//       _isLoading = true;
//     });
//     try {
//       final customerCode = widget.customerCodeController.text;
//       http.Response response = await http.post(
//           Uri.parse('$baseUrl/customizeScheme?customer_code=$customerCode&company_id=${ShopNamePage.id.toString()}&mpin=${widget.pin}'));
//       if (response.statusCode == 200) {
//         debugPrint('view scheme customized api Success');
//         debugPrint('Response body: ${response.body}');
//         dynamic responseData = json.decode(response.body);
//         GetCustomerCustomizedSchemeData getCustomerSchemeData =
//         GetCustomerCustomizedSchemeData.fromJson(responseData);
//         setState(() {
//           id = getCustomerSchemeData.totalScheme!.id;
//           plan = getCustomerSchemeData.totalScheme!.plan;
//           planDuration = getCustomerSchemeData.totalScheme!.planDuration;
//           schemeAmount = getCustomerSchemeData.totalScheme!.schemeAmount;
//           companyId = getCustomerSchemeData.totalScheme!.companyId;
//           customizedPayments = getCustomerSchemeData.customizedPayments;
//           debugPrint('id:$id');
//         });
//       } else {
//         debugPrint('Failed with status code: ${response.statusCode}');
//       }
//     } catch (e) {
//       debugPrint('Error: $e');
//     } finally {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }
//
//   @override
//   void initState() {
//     if (widget.boxId == 1 || widget.boxId == 3) {
//       getViewFixedScheme();
//     } else if (widget.boxId == 2) {
//       getViewCustomizedScheme();
//     }
//     super.initState();
//   }
//
//   @override
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         appBar: AppBarDesign(
//           onTap: () {
//             Navigator.pop(context);
//           },
//         ),
//         body: Stack(
//           children: [
//             Column(
//               children: [
//                 Container(
//                   color: Colors.transparent,
//                   alignment: Alignment.center,
//                   padding: const EdgeInsets.all(20.0),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Scheme : $plan',
//                         style: const TextStyle(
//                           fontSize: 18.0,
//                           color: Colors.orange,
//                           fontWeight: FontWeight.w600,
//                           fontFamily: 'Montserrat',
//                         ),
//                       ),
//                       const SizedBox(height: 7.0),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Text(
//                             'Duration : ',
//                             style: TextStyle(
//                               fontSize: 18.0,
//                               color: Colors.orange,
//                               fontWeight: FontWeight.w600,
//                               fontFamily: 'Montserrat',
//                             ),
//                           ),
//                           widget.boxId == 2
//                               ? const Text(
//                             '11 months',
//                             style: TextStyle(
//                               fontSize: 18.0,
//                               color: Colors.orange,
//                               fontWeight: FontWeight.w600,
//                               fontFamily: 'Montserrat',
//                             ),
//                           )
//                               : Text(
//                             '$planDuration months',
//                             style: const TextStyle(
//                               fontSize: 18.0,
//                               color: Colors.orange,
//                               fontWeight: FontWeight.w600,
//                               fontFamily: 'Montserrat',
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 7.0),
//                       Text(
//                         'Scheme amount : INR  $schemeAmount',
//                         style: const TextStyle(
//                           fontSize: 18.0,
//                           color: Colors.orange,
//                           fontWeight: FontWeight.w600,
//                           fontFamily: 'Montserrat',
//                         ),
//                       ),
//                       const SizedBox(height: 20.0),
//                       if (_isLoading == true) const Center(child: CircularProgressIndicator()) else
//                         SingleChildScrollView(
//                           scrollDirection: Axis.horizontal,
//                           child:
//                           DataTable(
//                               columns: const [
//                                 DataColumn(label: Text('ID')),
//                                 DataColumn(label: Text('Customer Code')),
//                                 DataColumn(label: Text('Customer Name')),
//                                 DataColumn(label: Text('Scheme Name')),
//                                 DataColumn(label: Text('Paid Date')),
//                                 DataColumn(label: Text('Paid Amount')),
//                               ],
//                               rows: widget.boxId==1 && widget.boxId==3?fixedPayments?.map((payment) {
//                                 return DataRow(cells: [
//                                   DataCell(Text(payment.id.toString())),
//                                   DataCell(Text(payment.customerId ?? '')),
//                                   DataCell(Text(payment.cusName ?? '')),
//                                   DataCell(Text(payment.schemeName ?? '')),
//                                   DataCell(Text(payment.paidDate ?? '')),
//                                   DataCell(Text(payment.paidAmount.toString())),
//                                 ]);
//                               }).toList() ?? []:customizedPayments?.map((payment) {
//                                 return DataRow(cells: [
//                                   DataCell(Text(payment.id.toString())),
//                                   DataCell(Text(payment.customerId ?? '')),
//                                   DataCell(Text(payment.customerName ?? '')),
//                                   DataCell(Text(payment.schemeName ?? '')),
//                                   DataCell(Text(payment.payDate ?? '')),
//                                   DataCell(Text(payment.paidAmount.toString())),
//                                 ]);
//                               }).toList() ?? []
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             Positioned(
//               bottom: 0,
//               left: 0,
//               right: 0,
//               child: Image.asset(
//                 'images/goldCoins.jpg',
//                 fit: BoxFit.fill,
//                 height: 120,
//               ),
//             ),
//             Positioned(
//               bottom: 150,
//               left: 140,
//               child:  Center(
//                 child: MaterialButtonDesign(
//                   height: 30,
//                   width: 100,
//                   text: 'Pay Monthly',
//                   onTap: () {
//                     if (widget.boxId == 1) {
//                       Navigator.of(context)
//                           .push(MaterialPageRoute(
//                         builder: (context) =>
//                             FixedPayment(
//                               customerCodeController: widget
//                                   .customerCodeController,
//                               schemeId: id.toString(),
//                               schemeName: plan ?? "",
//                               txt1: widget.txt1,
//                             ),
//                       ));
//                     } else if (widget.boxId == 2) {
//                       Navigator.of(context)
//                           .push(MaterialPageRoute(
//                         builder: (context) =>
//                             CustomizedPayment(
//                               customerCodeController: widget
//                                   .customerCodeController,
//                               schemeId: id.toString(),
//                               schemeName: plan ?? "",
//                               txt1: widget.txt1,
//                             ),
//                       ));
//                     } else if (widget.boxId == 3) {
//                       Navigator.of(context)
//                           .push(MaterialPageRoute(
//                         builder: (context) =>
//                             InstallmentPayment(
//                               customerCodeController: widget
//                                   .customerCodeController,
//                               schemeId: id.toString(),
//                               schemeName: plan ?? "",
//                               txt1: widget.txt1,
//                             ),
//                       ));
//                     }
//                   },
//                 ),
//               ),)
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/payment/customized/ui/customized_page.dart';
import 'package:gold_scheme_project/screens/payment/fixed/ui/fixed_page.dart';
import 'package:gold_scheme_project/screens/payment/installment/ui/installment_page.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:http/http.dart' as http;

import '../data/GetCustomerCustomizedSchemeData.dart';
import '../data/GetCustomerFixedSchemeData.dart';

class ViewCustomerScheme extends StatefulWidget {
  final TextEditingController customerCodeController;
  final TextEditingController txt1;
  final int boxId;
  final String pin;
  const ViewCustomerScheme(
      {super.key,
      required this.customerCodeController,
      required this.boxId,
      required this.txt1,
      required this.pin});
  @override
  State<ViewCustomerScheme> createState() => _ViewCustomerSchemeState();
}

class _ViewCustomerSchemeState extends State<ViewCustomerScheme> {
  num? id;
  String? plan;
  num? planDuration;
  num? companyId;
  num? schemeAmount;
  bool _isLoading = false;
  List<FixedPayments>? fixedPayments;
  List<CustomizedPayments>? customizedPayments;

  Future<void> getViewFixedScheme() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final customerCode = widget.customerCodeController.text;
      http.Response response = await http.post(Uri.parse(
          '$baseUrl/fixedScheme?customer_code=$customerCode&company_id=${ShopNamePage.id.toString()}&mpin=${widget.pin}'));
      if (response.statusCode == 200) {
        debugPrint('view scheme api Success');
        debugPrint('Response body: ${response.body}');
        dynamic responseData = json.decode(response.body);

        GetCustomerFixedSchemeData getCustomerSchemeData =
            GetCustomerFixedSchemeData.fromJson(responseData);
        setState(() {
          id = getCustomerSchemeData.totalScheme?.id;
          plan = getCustomerSchemeData.totalScheme?.plan;
          planDuration = getCustomerSchemeData.totalScheme?.planDuration;
          schemeAmount = getCustomerSchemeData.totalScheme?.schemeAmount;
          companyId = getCustomerSchemeData.totalScheme?.companyId;
          fixedPayments = getCustomerSchemeData.fixedPayments;
          debugPrint('id:$plan');
          debugPrint('id:$id');
        });
      } else {
        debugPrint('Failed with status code: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> getViewCustomizedScheme() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final customerCode = widget.customerCodeController.text;
      http.Response response = await http.post(Uri.parse(
          '$baseUrl/customizeScheme?customer_code=$customerCode&company_id=${ShopNamePage.id.toString()}&mpin=${widget.pin}'));
      if (response.statusCode == 200) {
        debugPrint('view scheme customized api Success');
        debugPrint('Response body: ${response.body}');
        dynamic responseData = json.decode(response.body);
        GetCustomerCustomizedSchemeData getCustomerSchemeData =
            GetCustomerCustomizedSchemeData.fromJson(responseData);
        setState(() {
          id = getCustomerSchemeData.totalScheme?.id;
          plan = getCustomerSchemeData.totalScheme?.plan;
          planDuration = getCustomerSchemeData.totalScheme?.planDuration;
          schemeAmount = getCustomerSchemeData.minAmount;
          companyId = getCustomerSchemeData.totalScheme?.companyId;
          customizedPayments = getCustomerSchemeData.customizedPayments;
          debugPrint('id:$id');
        });
      } else {
        debugPrint('Failed with status code: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    if (widget.boxId == 1 || widget.boxId == 3) {
      getViewFixedScheme();
    } else if (widget.boxId == 2) {
      getViewCustomizedScheme();
    }
    super.initState();
  }

  @override
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBarDesign(
          onTap: () {
            Navigator.pop(context);
          },
        ),
        body: Stack(
          children: [
            Column(
              children: [
                Container(
                  color: Colors.transparent,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Scheme : $plan',
                        style: const TextStyle(
                          fontSize: 18.0,
                          color: Colors.orange,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                      const SizedBox(height: 7.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Duration : ',
                            style: TextStyle(
                              fontSize: 18.0,
                              color: Colors.orange,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Montserrat',
                            ),
                          ),
                          widget.boxId == 2
                              ? const Text(
                                  '11 months',
                                  style: TextStyle(
                                    fontSize: 18.0,
                                    color: Colors.orange,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Montserrat',
                                  ),
                                )
                              : Text(
                                  '$planDuration months',
                                  style: const TextStyle(
                                    fontSize: 18.0,
                                    color: Colors.orange,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Montserrat',
                                  ),
                                ),
                        ],
                      ),
                      const SizedBox(height: 7.0),
                      Text(
                        'Scheme amount : INR  $schemeAmount',
                        style: const TextStyle(
                          fontSize: 18.0,
                          color: Colors.orange,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                      const SizedBox(height: 20.0),
                      if (_isLoading == true)
                        const Center(child: CircularProgressIndicator())
                      else
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: DataTable(
                              columns: const [
                                // DataColumn(label: Text('ID',   style: TextStyle(
                                //   fontSize: 18.0,
                                //   // color: Colors.orange,
                                //   fontWeight: FontWeight.w600,
                                //   fontFamily: 'Montserrat',
                                // ),)),
                                DataColumn(
                                    label: Text(
                                  'Customer Code',
                                  style: TextStyle(
                                    fontSize: 18.0,
                                    // color: Colors.orange,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Montserrat',
                                  ),
                                )),
                                DataColumn(
                                    label: Text(
                                  'Customer Name',
                                  style: TextStyle(
                                    fontSize: 18.0,
                                    // color: Colors.orange,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Montserrat',
                                  ),
                                )),
                                DataColumn(
                                    label: Text(
                                  'Scheme Name',
                                  style: TextStyle(
                                    fontSize: 18.0,
                                    // color: Colors.orange,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Montserrat',
                                  ),
                                )),
                                DataColumn(
                                    label: Text(
                                  'Paid Date',
                                  style: TextStyle(
                                    fontSize: 18.0,
                                    // color: Colors.orange,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Montserrat',
                                  ),
                                )),
                                DataColumn(
                                    label: Text(
                                  'Paid Amount',
                                  style: TextStyle(
                                    fontSize: 18.0,
                                    // color: Colors.orange,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Montserrat',
                                  ),
                                )),
                              ],
                              rows: widget.boxId == 1 || widget.boxId == 3
                                  ? fixedPayments?.map((payment) {
                                        return DataRow(cells: [
                                          // DataCell(Center(child: Text(
                                          //   payment.id.toString(),style: const TextStyle(
                                          //   fontSize: 18.0,
                                          //   // color: Colors.orange,
                                          //   fontWeight: FontWeight.w500,
                                          //   fontFamily: 'Montserrat',
                                          // ),))),
                                          DataCell(Center(
                                              child: Text(
                                            payment.customerId ?? '',
                                            style: const TextStyle(
                                              fontSize: 18.0,
                                              // color: Colors.orange,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ))),
                                          DataCell(Center(
                                              child: Text(
                                            payment.cusName ?? '',
                                            style: const TextStyle(
                                              fontSize: 18.0,
                                              // color: Colors.orange,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ))),
                                          DataCell(Center(
                                              child: Text(
                                            payment.schemeName ?? '',
                                            style: const TextStyle(
                                              fontSize: 18.0,
                                              // color: Colors.orange,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ))),
                                          DataCell(Center(
                                              child: Text(
                                            payment.paidDate ?? '',
                                            style: const TextStyle(
                                              fontSize: 18.0,
                                              // color: Colors.orange,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ))),
                                          DataCell(Center(
                                              child: Text(
                                            payment.paidAmount.toString(),
                                            style: const TextStyle(
                                              fontSize: 18.0,
                                              // color: Colors.orange,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ))),
                                        ]);
                                      }).toList() ??
                                      []
                                  : customizedPayments?.map((payment) {
                                        return DataRow(cells: [
                                          // DataCell(Center(child: Text(payment.id.toString(),style: const TextStyle(
                                          //   fontSize: 18.0,
                                          //   // color: Colors.orange,
                                          //   fontWeight: FontWeight.w500,
                                          //   fontFamily: 'Montserrat',
                                          // ),))),
                                          DataCell(Center(
                                              child: Text(
                                            payment.customerId ?? '',
                                            style: const TextStyle(
                                              fontSize: 18.0,
                                              // color: Colors.orange,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ))),
                                          DataCell(Center(
                                              child: Text(
                                            payment.customerName ?? '',
                                            style: const TextStyle(
                                              fontSize: 18.0,
                                              // color: Colors.orange,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ))),
                                          DataCell(Center(
                                              child: Text(
                                            payment.schemeName ?? '',
                                            style: const TextStyle(
                                              fontSize: 18.0,
                                              // color: Colors.orange,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ))),
                                          DataCell(Center(
                                              child: Text(
                                            payment.payDate ?? '',
                                            style: const TextStyle(
                                              fontSize: 18.0,
                                              // color: Colors.orange,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ))),
                                          DataCell(Center(
                                              child: Text(
                                            payment.paidAmount.toString(),
                                            style: const TextStyle(
                                              fontSize: 18.0,
                                              // color: Colors.orange,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ))),
                                        ]);
                                      }).toList() ??
                                      []),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Image.asset(
                'images/goldCoins.jpg',
                fit: BoxFit.fill,
                height: 120,
              ),
            ),
            Positioned(
              bottom: 150,
              left: 110,
              child: Center(
                child: MaterialButtonDesign(
                  height: 30,
                  width: 100,
                  text: 'Pay Monthly',
                  onTap: () {
                    if (widget.boxId == 1) {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => FixedPayment(
                          customerCodeController: widget.customerCodeController,
                          schemeId: id.toString(),
                          schemeName: plan ?? "",
                          txt1: widget.txt1,
                        ),
                      ));
                    } else if (widget.boxId == 2) {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => CustomizedPayment(
                          customerCodeController: widget.customerCodeController,
                          schemeId: id.toString(),
                          schemeName: plan ?? "",
                          txt1: widget.txt1,
                        ),
                      ));
                    } else if (widget.boxId == 3) {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => InstallmentPayment(
                          customerCodeController: widget.customerCodeController,
                          schemeId: id.toString(),
                          schemeName: plan ?? "",
                          txt1: widget.txt1,
                        ),
                      ));
                    }
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
