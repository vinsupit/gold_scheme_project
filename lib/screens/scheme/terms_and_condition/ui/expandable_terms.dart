import 'package:flutter/material.dart';

class ExpandableTerms extends StatefulWidget {
  const ExpandableTerms({super.key});

  @override
  _ExpandableTermsState createState() => _ExpandableTermsState();
}

class _ExpandableTermsState extends State<ExpandableTerms> {
  bool _expanded = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap:(){
            setState(() {
              _expanded = !_expanded;
            });
          },
          child:_expanded ==false ?
          Text(
            _expanded ? 'Read less' : 'Read more',
            style: const TextStyle(
              color: Color(0XFFFF9300),
              fontWeight: FontWeight.bold,
              fontSize: 16,
                fontFamily: 'Montserrat'
            ),
          ): const Text('')
        ),
        if (_expanded)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildTerm('11. Collect receipt for amount remitted from Pothys Swarna Mahal. It is mandatory.'),
              buildTerm('12. In case, upi was done through Cheque/ PDC/ UPI (Gpay, PhonePay, etc.), receipt can be obtained via whatsapp/mail.'),
              buildTerm('13. Benefits under the scheme can be availed only if regular monthly payments are made.'),
              buildTerm('14. Partial withdrawal from the advance paid will not be allowed.'),
              buildTerm('15. GST charges are levied as per Govt. norms.'),
              buildTerm('16. Produce proof of ID and bank passbook at the time of joining and redemption.'),
              buildTerm('17. On completion of eleven months from the date of enrollment, the customer will be eligible to purchase the selected gold jewellery with no wastage (VA) up to 18% under New Swarna Subhiksham purchase plan, including gold coins and all special items like antique, precious, bridal jewellery & pooja items limited to the accumulated gold weight, however, if the customer wishes to purchase diamond jewellery, platinum jewellery, silver articles or silver jewellery, the customer will be eligible for the benefits as listed in the benefits table.'),
              buildTerm('18. Customers who choose to pre-close within 6 months of enrollment will not be eligible for any benefits.'),
              buildTerm('19. Customers will have to bring the passbook if opted every month while paying the advance amount, and should be surrendered at the time of purchase of jewellery.'),
              buildTerm('20. In case of change in address or loss of customer receipt book, the customer should inform the company immediately and apply for a new customer receipt book with KYC details.'),
              buildTerm('21. Payment of monthly advance against jewellery purchase plan beyond the stipulated period will not be allowed.'),
              buildTerm('22. The customer will be eligible for no wastage (VA) up to 18% off on VA on purchase only after they have paid all the advance payments continuously. The customer will not be able to continue in the event of default in the monthly advance upi, hence it is requested that a customer pays the advance upi continuously without fail.'),
              buildTerm('23. Customer advance amount will be refunded to their respective bank account if not purchased within 345 days from the date of enrollment.'),
              buildTerm('24. When the customer purchases jewellery in excess of accumulated gold weight, the wastage (VA) as applicable will be borne by the customer for the excess weight.'),
              buildTerm('25. Stone charges are applicable.'),
              buildTerm('26. No interest applicable for any advance paid.'),
              buildTerm('27. The customer’s signature will be verified at the time of delivery.'),
              buildTerm('28. Company at its sole discretion can alter, amend, modify, add or delete any or all of the terms and conditions from time to time.'),
              buildTerm('29. Customization of jewellery is not allowed under this scheme, customer can choose only from available merchandise during the time of purchase.'),
              buildTerm('30. Any dispute would be subject to Chennai High Court jurisdiction only.'),
            ],
          ),
      ],
    );
  }

  Widget buildTerm(String term) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        term,
        style: const TextStyle(
          fontSize: 16.0,
            fontFamily: 'Montserrat'
        ),
      ),
    );
  }
}
