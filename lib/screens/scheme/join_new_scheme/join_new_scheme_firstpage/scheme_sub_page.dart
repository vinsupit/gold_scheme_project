import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/scheme/join_new_scheme/join_new_scheme_firstpage/static_method.dart';
import 'package:gold_scheme_project/screens/scheme/join_new_scheme/scheme_details/ui/scheme_details_page.dart';
import 'package:gold_scheme_project/screens/scheme/join_new_scheme/scheme_details_form/ui/scheme_details_form_page.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';
class SchemeSubPage extends StatefulWidget {
  const SchemeSubPage({super.key});

  @override
  State<SchemeSubPage> createState() => _SchemeSubPageState();
}

class _SchemeSubPageState extends State<SchemeSubPage> {
  StaticMethod staticMethod =StaticMethod();
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      appBar: AppBarDesign(onTap: (){
        Navigator.pop(context);
      }),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 15.0,right: 10.0,top: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StaticMethod.design(),
              Center(
                child: MaterialButtonDesign(
                  width: 330,
                  height: 42,
                  text: 'Purchase Scheme',
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => const SchemeDetailsForm()));
                  }
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              InkWell(
                onTap: (){
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => const SchemeDetails()));
                },
                child: Center(
                  child: Container(
                    height: 42,
                    width: 330,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: const Color(0XFFFF9300),width: 3)
                    ),
                    child: const Center(
                      child: Text('View Details',style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Montserrat',
                        color: Color(0XFFFF9300)
                      ),),
                    ),
                  ),
                ),
              ),
             Padding(
               padding: const EdgeInsets.only(top: 20,left: 30),
               child: Row(
                 children: [
                   StaticMethod.containerDesign('Upto 0.5gm \nextra instantly'),
                   const SizedBox(
                  width: 20,
                   ),
                   StaticMethod.containerDesign('Redeem at 300+ \nPartner Jewellers')
                 ],
               ),
             ),
              Padding(
                padding: const EdgeInsets.only(top: 20,left: 30),
                child: Row(
                  children: [
                   StaticMethod.containerDesign('In 12 month get \n0.5gm extra'),
                    const SizedBox(
                      width: 20,
                    ),
                    StaticMethod.containerDesign('Trusted by 25,000+\nuser')
                  ],
                ),
              ),
              const SizedBox(
                height: 50,
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
