import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/report/ui/fixed_report.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
import 'package:http/http.dart'as http;

class FixedReportCard extends StatefulWidget {
  final TextEditingController customerCode;
  final int boxRId;
  FixedReportCard({Key? key, required this.customerCode, required this.boxRId})
      : super(key: key);

  @override
  State<FixedReportCard> createState() => _FixedReportCardState();
}

class _FixedReportCardState extends State<FixedReportCard> {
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
        debugPrint('customer code api Success');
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
            const Padding(
              padding: EdgeInsets.only(left: 5, right: 5),
              child: SizedBox(
                  width: 450,
                  child: Divider(
                    thickness: 1,
                    color: Colors.black,
                  )),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 0, right: 2.0, top: 0.0),
              child: Row(
                children: [
                  Image.asset(
                      'images/double arrow.png'),
                  const SizedBox(
                      width: 5),
                  const Text(
                    'Fixed Report Customer ID',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w700, fontFamily: 'Montserrat',),

                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: TextFormField(
                // keyboardType: TextInputType.phone,

                decoration: const InputDecoration(
                  hintText: 'Enter Code here',
                  hintStyle:
                  TextStyle(fontSize: 15, fontWeight: FontWeight.w700, fontFamily: 'Montserrat',),
                  border: OutlineInputBorder(),
                ),
                controller: widget.customerCode,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your customer code';
                  }
                  return null;
                },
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
                        builder: (context) => FixedReport(customerCodeController: widget.customerCode),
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
