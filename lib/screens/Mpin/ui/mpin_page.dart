import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/background/background_page.dart';
import 'package:gold_scheme_project/screens/bottom_navbar/bottom_navbar_page.dart';
import 'package:gold_scheme_project/widgets/box_model_input_box.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
class MPinPage extends StatefulWidget {
  const MPinPage({super.key});

  @override
  State<MPinPage> createState() => _MPinPageState();
}

class _MPinPageState extends State<MPinPage> {
  TextEditingController txt1 =TextEditingController();
  TextEditingController txt2=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body: Background(
        icon: InkWell(
          onTap: (){
            Navigator.pop(context);
          },
            child: const Column(
              children: [
                Icon(Icons.arrow_circle_left_outlined,size: 40.0,color: Colors.black54,),
                Text(
                  'Back ',style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
                )
              ],
            )
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 100,left: 20.0,right: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Center(child: Image.asset('images/mpin.png')),
             const Center(
               child: Text(
                 'Set MPin',style: TextStyle(
                 fontSize: 18,
                 fontWeight: FontWeight.w600,
                 fontFamily: 'Montserrat'
               ),
               ),
             ),
             const Center(
               child: SizedBox(
                 width: 60,
                 child: Divider(
                   color: Color(0XFFFF9300),
                   thickness: 2,
                 ),
               ),
             ),
             const Text(
               'MPin',
               style: TextStyle(
                 fontSize: 18,
                 fontWeight: FontWeight.w400,
                   fontFamily: 'Montserrat'
               ),

             ),
             const Padding(
               padding: EdgeInsets.only(left: 5),
               child: SizedBox(
                 width: 40,
                 child: Divider(
                   color: Color(0XFFFF9300),
                   thickness: 2,
                 ),
               ),
             ),
             Center(
               child: SizedBox(
                 height: 100,
                 width: 300.0,
                 child: Card(
                   color: Colors.white,
                   elevation: 5,
                   shape: RoundedRectangleBorder(
                     borderRadius: BorderRadius.circular(10),
                   ),
                   child:  BoxModelInputBox(context: context, controller: txt1),
                 ),
               ),
             ),
             const SizedBox(
               height: 20.0,
             ),
             const Text(
               'Confirm MPin',
               style: TextStyle(
                   fontSize: 18,
                   fontWeight: FontWeight.w400,
                   fontFamily: 'Montserrat'
               ),

             ),
             const Padding(
               padding: EdgeInsets.only(left: 10),
               child: SizedBox(
                 width: 110,
                 child: Divider(
                   color: Color(0XFFFF9300),
                   thickness: 2,
                 ),
               ),
             ),
             Center(
               child: SizedBox(
                 height: 100,
                 width: 300.0,
                 child: Card(
                   color: Colors.white,
                   elevation: 5,
                   shape: RoundedRectangleBorder(
                     borderRadius: BorderRadius.circular(10),
                   ),
                   child:  BoxModelInputBox(context: context, controller: txt2),
                 ),
               ),
             ),
             const SizedBox(
               height: 20.0,
             ),
             Center(
               child: MaterialButtonDesign(
                 width: 101,
                 height: 54,
                 text: 'Confirm',
                 onTap: () => Navigator.of(context).push(MaterialPageRoute(
                     builder: (context) => const BottomNavigationBarExample())),
               ),
             ),
           ],
          ),
        ),
      ),
    ));
  }
}
