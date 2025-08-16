import 'package:flutter/material.dart';
class MonthsContainer extends StatefulWidget {
  final String text;


  MonthsContainer({super.key, required this.text, });

  @override
  _MonthsContainerState createState() => _MonthsContainerState();
}

class _MonthsContainerState extends State<MonthsContainer> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey,width: 1.5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 15),
        child: Row(
          children: [
            Checkbox(
              activeColor:const Color(0XFFFF9300) ,
              value: isChecked,
              onChanged: (bool? value) {
                setState(() {
                  isChecked = value!;
                });
              },
            ),
            const SizedBox(
              width: 10.0,
            ),
            Text(
              widget.text,
              style: const TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),
            ),
            const SizedBox(
              width: 150.0,
            ),
            const Text(
              '₹ 500',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
