import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/upi/ui/upi_page.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

class InstallmentPaymentApiMethod{
String error='';
  void postInstalmentPay (String schemeId,schemeName,schemeAmount,startDate,duration,customerId,
      customerName,phone,paymentMode,reference,date,time,cusId,period,paidAmount
      ,int companyId,pinNo,tPay,balanceAmount,BuildContext context )async{
    try{
      http.Response response = await post(Uri.parse('$baseUrl/installpay'),
          body: {
            "company_id": companyId.toString(),
            "scheme_id": schemeId,
            "scheme_name":schemeName,
            "scheme_amount": schemeAmount,
            "scheme_start_date": startDate,
            "duriation":duration,
            "customer_id": customerId,
            "customer_name": customerName,
            "phone_no":phone,
            "payed_mode": paymentMode,
            "reference_number": reference,
            "paid_date": date,
            "paid_time": time,
            "cus_id": cusId,
            "period": period,
            "paid_amount": paidAmount,
            "pin_number":pinNo,
            "total_paymonth":tPay.toString(),
            "balance_amount": balanceAmount.toString()

          }
      );
      debugPrint('Response status code: ${response.statusCode}');
      debugPrint('Response body: ${response.body}');
      if(response.statusCode== 200){
        debugPrint('Installment Pay Success');
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>  const UpiPage()));
      }
      else if (response.statusCode == 400){
        error = response.body;
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(
            content: Text(error),
          ),
        );
      }
      else{
        debugPrint('response code : ${response.statusCode}');
        debugPrint('Installment Pay Failed');
      }
    }
    catch (e, stack) {

      debugPrint(e.toString());
      debugPrint(stack.toString());
    }
  }

}