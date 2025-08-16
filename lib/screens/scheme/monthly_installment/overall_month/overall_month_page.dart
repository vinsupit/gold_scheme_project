import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/scheme/monthly_installment/overall_month/month_container.dart';
import 'package:gold_scheme_project/screens/upi/ui/upi_page.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';


class OverallMonthPage extends StatefulWidget {
  const OverallMonthPage({super.key});

  @override
  State<OverallMonthPage> createState() => _OverallMonthPageState();
}

class _OverallMonthPageState extends State<OverallMonthPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBarDesign(
        onTap: () {
          Navigator.pop(context);
        },
      ),
      bottomSheet: Container(
        color: Colors.white,
       height: 80,
        child: Center(
         child: MaterialButtonDesign(
              height: 20,
              width: 200,
              text: 'Pay Now',
              onTap: () {
                Navigator.of(context)
                    .push(MaterialPageRoute(builder: (context) => UpiPage()));
              }),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 20, left: 10.0, right: 10.0),
          child: Column(
            children: [
              Container(
                height: 150,
                decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(10.0),
                    border:
                        Border.all(color: const Color(0XFFFF9300), width: 2)),
                child: const Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Super Gold Weight',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: 20.0,
                      ),
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'SKVM3737MV11',
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.red,
                                    fontWeight: FontWeight.w400),
                              ),
                              SizedBox(
                                height: 7.0,
                              ),
                              Text(
                                'Devi Priya',
                                style: TextStyle(
                                    fontSize: 21,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400),
                              )
                            ],
                          ),
                          SizedBox(
                            width: 70.0,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Installment Amount',
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.red,
                                    fontWeight: FontWeight.w400),
                              ),
                              SizedBox(
                                height: 7.0,
                              ),
                              Text(
                                '₹ 500',
                                style: TextStyle(
                                    fontSize: 21,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400),
                              )
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 10.0,
              ),
              MonthsContainer(
                text: '24_Apr-2024',
              ),
              const SizedBox(
                height: 15.0,
              ),
              MonthsContainer(
                text: '24_May-2024',
              ),
              const SizedBox(
                height: 15.0,
              ),
              MonthsContainer(
                text: '24_Jun-2024',
              ),
              const SizedBox(
                height: 15.0,
              ),
              MonthsContainer(
                text: '24_Jul-2024',
              ),
              const SizedBox(
                height: 15.0,
              ),
              MonthsContainer(
                text: '24_Aug-2024',
              ),
              const SizedBox(
                height: 15.0,
              ),
              MonthsContainer(
                text: '24_Sep-2024',
              ),
              const SizedBox(
                height: 15.0,
              ),
              MonthsContainer(
                text: '24_Oct-2024',
              ),
              const SizedBox(
                height: 15.0,
              ),
              MonthsContainer(
                text: '24_Nov-2024',
              ),
              const SizedBox(
                height: 15.0,
              ),
              MonthsContainer(
                text: '24_Dec-2024',
              ),
              const SizedBox(
                height: 15.0,
              ),
              MonthsContainer(
                text: '24_Jan-2025',
              ),
              const SizedBox(
                height: 15.0,
              ),
              MonthsContainer(
                text: '24_Feb-2025',
              ),
              const SizedBox(
                height: 15.0,
              ),
              MonthsContainer(
                text: '24_Mar-2025',
              ),
              const SizedBox(
                height: 20.0,
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
