import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/report/ui/Customize_ReportCard.dart';
import 'package:gold_scheme_project/screens/report/ui/Installment_ReportCard.dart';
import 'package:gold_scheme_project/screens/report/ui/fixed_ReportCard.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({Key? key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {


  TextEditingController customerCode = TextEditingController();
  int boxId = 0;

  Widget _buildReportCard(int boxId) {
    switch (boxId) {
      case 1:
        return FixedReportCard(customerCode: customerCode, boxRId: 1,);
      case 2:
        return CustomizedReportCard(customerCode: customerCode,boxRId: 2,);
      case 3:
        return InstallmentReportCard(customerCode: customerCode, boxRId: 3,);
      default:
        return Container();
    }
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBarDesign(onTap: (){Navigator.pop(context);},),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 10, right: 10.0, top: 20.0),
                child: Text(
                  'Multi-Report Selection :',
                  style: TextStyle(
                    fontSize: 23,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w600,
                    decorationThickness: 1.7,
                    color: Color(0xFF2B2B2B),
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(left: 20, right: 15.0, top: 0.0),
                child: SizedBox(
                  width: 240,
                  child: Divider(
                    thickness: 3,
                    color: Colors.orange,
                  ),
                ),
              ),
              const SizedBox(height: 54),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ContainerReport(
                    onTap: () {
                      setState(() => boxId = 1);
                    },
                    text: 'Fixed',
                  ),
                  ContainerReport(
                    onTap: () {
                      setState(() => boxId = 2);
                    },
                    text: 'Customized',
                  ),
                  ContainerReport(
                    onTap: () {
                      setState(() => boxId = 3);
                    },
                    text: 'Installment',
                  ),
                ],
              ),
              SizedBox(height: 54),
              _buildReportCard(boxId),
            ],
          ),
        ),
      ),
    );
  }
}
class ContainerReport extends StatefulWidget {
  final String text;
  final VoidCallback onTap;

  ContainerReport({
    Key? key,
    required this.text,
    required this.onTap,
  }) : super(key: key);

  @override
  _ContainerReportState createState() => _ContainerReportState();
}

class _ContainerReportState extends State<ContainerReport> {
  late Color textColor;
  late Color buttonColor;
  final Color borderColor = Colors.orange;

  @override
  void initState() {
    super.initState();
    textColor = Colors.orange;
    buttonColor = Colors.white;
  }

  void _updateButtonColors(bool isPressed) {
    setState(() {
      textColor = isPressed ? Colors.white : Colors.orange;
      buttonColor = isPressed ? Colors.orange : Colors.white;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _updateButtonColors(true),
      onTapUp: (_) {
        _updateButtonColors(false);
        widget.onTap();
      },
      onTapCancel: () => _updateButtonColors(false),
      child: Container(
        width: 120,
        height: 40,
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: const BorderRadius.all(Radius.circular(15.0)),
          border: Border.all(
            color: borderColor, // Always orange
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            widget.text,
            style: TextStyle(
              fontSize: 16,
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}





