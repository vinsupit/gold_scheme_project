import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/scheme/join_new_scheme/scheme_details_form/ui/scheme_details_form_page.dart';

import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:gold_scheme_project/widgets/material_button.dart';

class SchemeDetails extends StatefulWidget {
  const SchemeDetails({super.key});

  @override
  State<SchemeDetails> createState() => _SchemeDetailsState();
}

class _SchemeDetailsState extends State<SchemeDetails> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBarDesign(
        onTap: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 15, top: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Scheme Name (Details)',
              style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Montserrat'),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 10.0),
              child: SizedBox(
                width: 210,
                child: Divider(
                  thickness: 2,
                  color: Color(0XFFFF9300),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(
                  'images/check-contained.png',
                  width: 24,
                  height: 24,
                ),
                const Text(
                  '24k Pure gold',
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: Color(0XFFFF9300),
                      fontFamily: 'Montserrat'),
                ),
                const SizedBox(
                  width: 10,
                ),
                Image.asset(
                  'images/Vector.png',
                  width: 24,
                  height: 24,
                ),
                const Text(
                  'Duration :12 Month',
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: Color(0XFFFF0000),
                      fontFamily: 'Montserrat'),
                ),
              ],
            ),
            const SizedBox(
              height: 50,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Column(
                children: [
                  _textDesign('Pure 24K Gold Assurance, 12-Month Investment.'),
                  _textDesign('Earn 1g Extra for Every 10g Invested!'),
                  _textDesign('Maximize Returns with Our Golden Offer!'),
                  _textDesign('Accelerate Wealth Growth: Join Today!'),
                  _textDesign('Stable Investment, Lucrative Rewards Assured!'),
                  _textDesign('Seize Opportunity, Secure Future Prosperity!'),
                  _textDesign(
                      'Effortless Investment, Guaranteed Golden Returns!'),
                  _textDesign('Transparent, Reliable, Profitable: Enroll Now!'),
                  _textDesign('Golden Future Awaits: Seize the Advantage!'),
                  _textDesign('Unlock Prosperity: Join Our Gold Scheme!'),
                ],
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            Center(
              child: MaterialButtonDesign(
                  width: 330,
                  height: 42,
                  text: 'Purchase Scheme',
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => const SchemeDetailsForm()));
                  }),
            ),
          ],
        ),
      ),
    ));
  }

  Widget _textDesign(String text) {
    return Row(
      children: [
        Image.asset(
          'images/Star 1.png',
          height: 10,
          width: 10,
        ),
        const SizedBox(
          width: 10,
        ),
        Text(
          text,
          style: const TextStyle(
            fontSize: 13.5,
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(
          height: 40,
        )
      ],
    );
  }
}
