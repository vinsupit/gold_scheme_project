import 'package:flutter/material.dart';
class StaticMethod{
  static Widget design(){
     return Column(
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         const Text('Scheme Name',style: TextStyle(
             fontSize: 20.0,
             fontWeight: FontWeight.w600,
             fontFamily: 'Montserrat'
         ),),
         const SizedBox(
           width: 130,
           child: Divider(
             thickness: 2,
             color: Color(0XFFFF9300),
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
             const Text('24k Pure gold',style: TextStyle(
                 fontWeight: FontWeight.w500,
                 fontSize: 13,
                 color:  Color(0XFFFF9300),
                 fontFamily: 'Montserrat'
             ),),
             const SizedBox(
               width: 10,
             ),
             Image.asset(
               'images/Vector.png',
               width: 24,
               height: 24,
             ),
             const Text('Duration :12 Month',style: TextStyle(
                 fontWeight: FontWeight.w500,
                 fontSize: 13,
                 color:  Color(0XFFFF0000),  fontFamily: 'Montserrat'
             ),),
           ],
         ),
         const SizedBox(
           height: 20,
         ),
         const Text('10 gm +1 gm \nGolden Bonanza',style: TextStyle(
             fontWeight: FontWeight.w600,
             fontSize: 25,
             color: Colors.black,
             fontFamily: 'Montserrat'
         ),),
         const SizedBox(
           height: 20,
         ),
         const Text('Get upto 1 gm gold extra  on every 10 g of gold inverstment',style: TextStyle(
             fontWeight: FontWeight.w400,
             fontSize: 20,
             color: Colors.black,
             fontFamily: 'Montserrat'
         ),),
         Center(
           child: Image.asset(
             'images/couple.png',
             width: 354,
             height: 274,
           ),
         ),
         const SizedBox(
           height: 20,
         ),
       ],
     );
   }
  static Widget containerDesign(String text){
    return  Container(
      height: 48,
      width: 158,
      decoration: BoxDecoration(
          color: Colors.orange.shade50,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: const Color(0XFFFF9300),width: 3)
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(
              'images/gold coin.png',
              width: 17,
              height: 17,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(text,style: const TextStyle(
                fontSize:12,
                fontWeight: FontWeight.w600,
                fontFamily: 'Montserrat',
                color: Color(0XFFFF0000)
            ),),
          ],
        ),
      ),
    );
  }
}

