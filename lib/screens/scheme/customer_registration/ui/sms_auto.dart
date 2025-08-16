// import 'package:flutter/material.dart';
// import 'package:sms_autofill/sms_autofill.dart';
//
//
// class SmsAutofillPage extends StatefulWidget {
//   const SmsAutofillPage({Key? key}) : super(key: key);
//
//   @override
//   State<SmsAutofillPage> createState() => _SmsAutofillPageState();
// }
//
// class _SmsAutofillPageState extends State<SmsAutofillPage> {
//   String _code = "";
//   String _signature = "Unknown";
//
//   @override
//   void initState() {
//     super.initState();
//     _initSmsListener();
//   }
//
//   Future<void> _initSmsListener() async {
//     final signature = await SmsAutoFill().getAppSignature;
//     setState(() {
//       _signature = signature;
//     });
//
//     SmsAutoFill().listenForCode();
//   }
//
//   @override
//   void dispose() {
//     SmsAutoFill().unregisterListener();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Plugin example app'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           mainAxisSize: MainAxisSize.max,
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: <Widget>[
//             const PhoneFieldHint(),
//             const Spacer(),
//             PinFieldAutoFill(
//               decoration: UnderlineDecoration(
//                 textStyle: const TextStyle(fontSize: 20, color: Colors.black),
//                 colorBuilder: FixedColorBuilder(Colors.black.withOpacity(0.3)),
//               ),
//               currentCode: _code,
//               onCodeSubmitted: (code) {},
//               onCodeChanged: (code) {
//                 if (code != null && code.length == 6) {
//                   FocusScope.of(context).requestFocus(FocusNode());
//                 }
//                 setState(() {
//                   _code = code ?? "";
//                 });
//               },
//             ),
//             const Spacer(),
//             ElevatedButton(
//               child: const Text('Listen for sms code'),
//               onPressed: () async {
//                 await SmsAutoFill().listenForCode();
//               },
//             ),
//             ElevatedButton(
//               child: const Text('Set code to 676566'),
//               onPressed: () {
//                 setState(() {
//                   _code = '676566';
//                 });
//               },
//             ),
//             const SizedBox(height: 8.0),
//             const Divider(height: 1.0),
//             const SizedBox(height: 4.0),
//             Text("App Signature: $_signature"),
//             const SizedBox(height: 4.0),
//             ElevatedButton(
//               child: const Text('Get app signature'),
//               onPressed: () async {
//                 final signature = await SmsAutoFill().getAppSignature;
//                 setState(() {
//                   _signature = signature;
//                 });
//               },
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CodeAutoFillTestPage()));
//               },
//               child: const Text("Test CodeAutoFill mixin"),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class CodeAutoFillTestPage extends StatefulWidget {
//   const CodeAutoFillTestPage({Key? key}) : super(key: key);
//
//   @override
//   State<CodeAutoFillTestPage> createState() => _CodeAutoFillTestPageState();
// }
//
// class _CodeAutoFillTestPageState extends State<CodeAutoFillTestPage> with CodeAutoFill {
//   String? _appSignature;
//   String? _otpCode;
//
//   @override
//   void codeUpdated() {
//     setState(() {
//       _otpCode = code;
//     });
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     listenForCode();
//
//     SmsAutoFill().getAppSignature.then((signature) {
//       setState(() {
//         _appSignature = signature;
//       });
//     });
//   }
//
//   @override
//   void dispose() {
//     super.dispose();
//     cancel();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     const textStyle = TextStyle(fontSize: 18);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Listening for code"),
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: <Widget>[
//           Padding(
//             padding: const EdgeInsets.fromLTRB(32, 32, 32, 0),
//             child: Text(
//               "This is the current app signature: $_appSignature",
//             ),
//           ),
//           const Spacer(),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 32),
//             child: Builder(
//               builder: (_) {
//                 if (_otpCode == null) {
//                   return const Text("Listening for code...", style: textStyle);
//                 }
//                 return Text("Code Received: $_otpCode", style: textStyle);
//               },
//             ),
//           ),
//           const Spacer(),
//         ],
//       ),
//     );
//   }
// }
