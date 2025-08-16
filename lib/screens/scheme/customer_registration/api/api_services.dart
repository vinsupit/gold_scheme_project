// import 'package:flutter/material.dart';
// import 'package:gold_scheme_project/const.dart';
// import 'package:gold_scheme_project/screens/bottom_navbar/bottom_navbar_page.dart';
// import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
// import 'package:http/http.dart';
// import 'package:http/http.dart' as http;
// import 'package:lottie/lottie.dart';
//
// import '../ui/register_otp_verification.dart';
//
// class RegistrationApiMethod {
//   void postMobileVerify( String phone,
//       BuildContext context,
//       bool? press,
//       num? schemeId,
//       String schemeAmount,TextEditingController mobileNo) async {
//     try {
//       http.Response response = await post(
//           Uri.parse('$baseUrl/mobileverification'),
//           body: {'phone': phone});
//       debugPrint('Response status code: ${response.statusCode}');
//       debugPrint('Response body: ${response.body}');
//       if (response.statusCode == 200) {
//         debugPrint('Mobile verification api  Success');
//         Navigator.of(context).push(MaterialPageRoute(builder: (context)=>
//             RegisterOTPVerification( press: press,
//               schemeId: schemeId,
//               schemeAmount:
//               schemeAmount,
//               mobile:mobileNo ,)));
//       } else {
//         debugPrint('response code : ${response.body}');
//         debugPrint('response code : ${response.statusCode}');
//       }
//     } catch (e, stack) {
//       debugPrint(e.toString());
//       debugPrint(stack.toString());
//     }
//   }
//
//   void postFixedRegister(
//       String schemeAmount,
//       customername,
//       phone,
//       address,
//       city,
//       state,
//       pincode,
//       nomineName,
//       idProff,
//       idProffNo,
//       pinNumber,
//       schemeDate,
//       schemeId,
//       schemeType,
//       BuildContext context,
//       String otp) async {
//     try {
//       http.Response response =
//           await post(Uri.parse('$baseUrl/fixedregister'), body: {
//         'company_id': ShopNamePage.id.toString(),
//         'scheme_id': schemeId,
//         'scheme_type': schemeType,
//         'scheme_amount': schemeAmount,
//         'scheme_date': schemeDate,
//         'customer_name': customername,
//         'phone': phone,
//         'address': address,
//         'city': city,
//         'state': state,
//         'pincode': pincode,
//         'nomine_name': nomineName,
//         'id_proof': idProff,
//         'id_proof_no': idProffNo,
//         'pin_number': pinNumber,
//         'otp': otp
//       });
//       debugPrint('Response status code: ${response.statusCode}');
//       debugPrint('Response body: ${response.body}');
//       if (response.statusCode == 200) {
//         debugPrint('Fixed Register Success');
//         Navigator.pop(context);
//         showDialog(
//           context: context,
//           builder: (BuildContext context) {
//             return AlertDialog(
//               title: const Text(
//                 'Registration Successful',
//                 style: TextStyle(
//                     fontSize: 20.0,
//                     fontWeight: FontWeight.w600,
//                     fontFamily: 'Montserrat'),
//               ),
//               content: Lottie.asset('assets/success.json'),
//               actions: <Widget>[
//                 TextButton(
//                   onPressed: () {
//                     Navigator.of(context).pushReplacement(MaterialPageRoute(
//                         builder: (context) =>
//                             const BottomNavigationBarExample()));
//                   },
//                   child: const Text(
//                     'OK',
//                     style: TextStyle(
//                         fontSize: 20.0,
//                         fontWeight: FontWeight.w600,
//                         fontFamily: 'Montserrat'),
//                   ),
//                 ),
//               ],
//             );
//           },
//         );
//       } else if (response.statusCode == 500) {
//         ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Enter Your Correct Details')));
//       } else {
//         debugPrint('response code : ${response.statusCode}');
//         debugPrint('Fixed Register Failed');
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//             content: Text(response.body,
//                 style: const TextStyle(
//                     fontSize: 20.0,
//                     fontWeight: FontWeight.w600,
//                     fontFamily: 'Montserrat'))));
//       }
//     } catch (e, stack) {
//       debugPrint(e.toString());
//       debugPrint(stack.toString());
//     }
//   }
//
//   void postCustomizedRegister(
//       String schemeAmount,
//       customername,
//       phone,
//       address,
//       city,
//       state,
//       pincode,
//       nomineName,
//       idProff,
//       idProffNo,
//       pinNumber,
//       schemeDate,
//       schemeId,
//       schemeType,
//       BuildContext context,
//       String otp) async {
//     try {
//       http.Response response =
//           await post(Uri.parse('$baseUrl/customizedregister'),
//               body: {
//         'company_id': ShopNamePage.id.toString(),
//         'scheme_id': schemeId,
//         'scheme_type': schemeType,
//         'scheme_minimum_amount': schemeAmount,
//         'scheme_date': schemeDate,
//         'customer_name': customername,
//         'phone': phone,
//         'address': address,
//         'city': city,
//         'state': state,
//         'pincode': pincode,
//         'nomine_name': nomineName,
//         'id_proof': idProff,
//         'id_proof_no': idProffNo,
//         'pin_number': pinNumber,
//         'otp': otp,
//       });
//       debugPrint('Response status code: ${response.statusCode}');
//       debugPrint('Response body: ${response.body}');
//       if (response.statusCode == 200) {
//         debugPrint('Customized Register Success');
//         Navigator.pop(context);
//         showDialog(
//           context: context,
//           builder: (BuildContext context) {
//             return AlertDialog(
//               title: const Text(
//                 'Registration Successful',
//                 style: TextStyle(
//                     fontSize: 20.0,
//                     fontWeight: FontWeight.w600,
//                     fontFamily: 'Montserrat'),
//               ),
//               content: Lottie.asset('assets/success.json'),
//               actions: <Widget>[
//                 TextButton(
//                   onPressed: () {
//                     Navigator.of(context).pushReplacement(MaterialPageRoute(
//                         builder: (context) =>
//                             const BottomNavigationBarExample()));
//                   },
//                   child: const Text(
//                     'OK',
//                     style: TextStyle(
//                         fontSize: 20.0,
//                         fontWeight: FontWeight.w600,
//                         fontFamily: 'Montserrat'),
//                   ),
//                 ),
//               ],
//             );
//           },
//         );
//       } else if (response.statusCode == 500) {
//         ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Enter Your Correct Details')));
//       } else {
//         debugPrint('response code : ${response.statusCode}');
//         debugPrint('Customized Register Failed');
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//             content: Text(response.body,
//                 style: const TextStyle(
//                     fontSize: 20.0,
//                     fontWeight: FontWeight.w600,
//                     fontFamily: 'Montserrat'))));
//       }
//     } catch (e, stack) {
//       debugPrint(e.toString());
//       debugPrint(stack.toString());
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/bottom_navbar/bottom_navbar_page.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:lottie/lottie.dart';

import '../ui/register_otp_verification.dart';

class RegistrationApiMethod{

  void mobileNoVerify(String mobileNo,schemeAmount,num? schemeId,bool? press,TextEditingController mobileNoController, BuildContext context) async {
    try{
      http.Response response = await post(Uri.parse('$baseUrl/mobileverification?phone=$mobileNo'),);
      if(response.statusCode == 200){
        debugPrint('MobileNo OTP send Successfully');
        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  RegisterOTPVerification(schemeAmount: schemeAmount,schemeId : schemeId,press:press ,mobileNo: mobileNoController,)));
      }
      else{
        debugPrint('response code : ${response.body}');
        debugPrint('response code : ${response.statusCode}');
        debugPrint('MobileNo send Failed');
        ScaffoldMessenger.of(context).showSnackBar( SnackBar(
            content: Text(response.body)));
      }
    }
    catch (e, stack) {
      debugPrint(e.toString());
      debugPrint(stack.toString());
    }
  }

  void postFixedRegister (String schemeAmount,customername,phone,address,city,state,pincode,nomineName,idProff,idProffNo,pinNumber,schemeDate,schemeId,schemeType,otp,BuildContext context)async{
    try{
      http.Response response = await post(Uri.parse('$baseUrl/fixedregister'),
          body: {
            'company_id':ShopNamePage.id.toString(),
            'scheme_id':schemeId,
            'scheme_type':schemeType,
            'scheme_amount':schemeAmount,
            'scheme_date':schemeDate,
            'customer_name':customername,
            'phone':phone,
            'address':address,
            'city':city,
            'state':state,
            'pincode':pincode,
            'nomine_name':nomineName,
            'id_proof':idProff,
            'id_proof_no':idProffNo,
            'pin_number':pinNumber,
            'otp': otp
          }
      );
      debugPrint('Response status code: ${response.statusCode}');
      debugPrint('Response body: ${response.body}');
      if(response.statusCode== 200){
        debugPrint('Fixed Register Success');
        Navigator.pop(context);
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Registration Successful',style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Montserrat'
              ),),
              content: Lottie.asset('assets/success.json'),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    //Navigator.popUntil(context, ModalRoute.withName('/page1'));
                    Navigator.of(context).pushReplacement(MaterialPageRoute(
                        builder: (context) =>
                        const BottomNavigationBarExample(initialIndex: 2)));
                  },
                  child: const Text('OK',style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Montserrat'
                  ),),
                ),
              ],
            );
          },
        );
      }
      else if(response.statusCode == 500){
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Enter Your Correct Details')));
      }

      else{
        debugPrint('response code : ${response.body}');
        debugPrint('response code : ${response.statusCode}');
        debugPrint('Fixed Register Failed');
        ScaffoldMessenger.of(context).showSnackBar( SnackBar(
            content: Text(response.body)));

      }
    }
    catch (e, stack) {

      debugPrint(e.toString());
      debugPrint(stack.toString());
    }
  }

  void postCustomizedRegister (String schemeAmount,customername,phone,address,city,state,pincode,nomineName,idProff,idProffNo,pinNumber,schemeDate,schemeId,schemeType,otp,BuildContext context)async{
    try{
      http.Response response = await post(Uri.parse('$baseUrl/customizedregister'),
          body: {
            'company_id':ShopNamePage.id.toString(),
            'scheme_id':schemeId,
            'scheme_type':schemeType,
            'scheme_minimum_amount':schemeAmount,
            'scheme_date':schemeDate,
            'customer_name':customername,
            'phone':phone,
            'address':address,
            'city':city,
            'state':state,
            'pincode':pincode,
            'nomine_name':nomineName,
            'id_proof':idProff,
            'id_proof_no':idProffNo,
            'pin_number':pinNumber,
            'otp':otp,
          }
      );
      debugPrint('Response status code: ${response.statusCode}');
      debugPrint('Response body: ${response.body}');
      if(response.statusCode== 200){
        debugPrint('Customized Register Success');
        Navigator.pop(context);
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Registration Successful',style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Montserrat'
              ),),
              content: Lottie.asset('assets/success.json'),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(MaterialPageRoute(
                        builder: (context) =>
                        const BottomNavigationBarExample(initialIndex: 2)));
                  },
                  child: const Text('OK',style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Montserrat'
                  ),),
                ),
              ],
            );
          },
        );

      }
      else if(response.statusCode == 500){
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Enter Your Correct Details')));
      }
      else{
        debugPrint('response code : ${response.statusCode}');
        debugPrint('Customized Register Failed');
        ScaffoldMessenger.of(context).showSnackBar( SnackBar(
            content: Text(response.body)));

      }
    }
    catch (e, stack) {

      debugPrint(e.toString());
      debugPrint(stack.toString());
    }
  }
}
