import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/report/ui/Installment_report.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:http/http.dart' as http;

import '../../shopName/ui/shop_name_page.dart';

class InstallmentReportCard extends StatefulWidget {
  final TextEditingController customerCode;
  final int boxRId;

  const InstallmentReportCard({Key? key, required this.customerCode, required this.boxRId}) : super(key: key);

  @override
  State<InstallmentReportCard> createState() => _InstallmentReportCardState();
}

class _InstallmentReportCardState extends State<InstallmentReportCard> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool error =false;
  Future<bool> postCustomerCode() async {
    try {
      String url = '$baseUrl/fixedSchemereport';
      http.Response response = await http.post(
        Uri.parse(url),
        body: {'customer_code': widget.customerCode.text,
          'company_id':ShopNamePage.id.toString()
        },
      );
      if (response.statusCode == 200) {
        debugPrint('Customer code API success');
        return true;
      } else {
        debugPrint('Failed with status code: ${response.statusCode}');
        debugPrint('Response body: ${response.body}');
        return false;
      }
    } catch (e) {
      debugPrint(e.toString());
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(width: 450, child: Divider(thickness: 1, color: Colors.black)),
            Row(
              children: [
                Image.asset('images/double arrow.png'),
                const SizedBox(width: 5),
                const Text(
                  'Installment Report Customer ID',
                  style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w700, fontFamily: 'Montserrat',),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: TextFormField(
                decoration: const InputDecoration(
                  hintText: 'Enter Code here',
                  hintStyle: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, fontFamily: 'Montserrat',),
                  border: OutlineInputBorder(),
                ),
                controller: widget.customerCode,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                validator: (value) => value!.isEmpty ? 'Please enter your customer code' : null,
              ),
            ),
            if(error == true)
              const Center(
                child: Text('Invalid customer code. Please try again.',style: TextStyle(
                    color: Colors.red,
                    fontSize: 15,
                    fontFamily: 'Montserrat'
                ),),
              ),
            const SizedBox(height: 20),
            Center(
              child: MaterialButtonDesign(
                height: 40,
                width: 200,
                text: 'Submit',
                onTap: () async {
                  setState(() {
                    error = false;
                  });
                  if (_formKey.currentState!.validate()) {
                    bool success = await postCustomerCode();
                    if (success) {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => InstallmentReport(customerCodeController: widget.customerCode),
                      ));
                    } else {
                      setState(() {
                        error = true;
                      });
                    }
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

