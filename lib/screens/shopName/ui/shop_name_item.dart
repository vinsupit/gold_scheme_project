import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/bottom_navbar/bottom_navbar_page.dart';

class ShopNameItem extends StatefulWidget {
  final String title;
  final String image;
  final  void Function() onTap;

  const ShopNameItem({
    required this.title,
    required this.image,
    required this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  State<ShopNameItem> createState() => _ShopNameItemState();
}

class _ShopNameItemState extends State<ShopNameItem> {
  final bool _isSelected = false;


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Card.filled(
        shadowColor: const Color(0XFFFFFFFF),
        color: _isSelected ? Colors.orange : Colors.white,
        elevation: 7,
        margin: const EdgeInsets.all(3),
        child: Row(
          children: [
            SizedBox(
              width: 150,
              height: 72,
              child: Image.network(
                widget.image,
                fit: BoxFit.fill,
              ),
            ),
            const SizedBox(width: 25),
            Expanded(
              child: Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  color: Color(0XFF000000),
                    fontFamily: 'Montserrat'
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}

