
import 'package:flutter/material.dart';

class CardDesign extends StatefulWidget {
  final Image image;
  final String text;
  final String rate;
  final VoidCallback? onFavoriteChanged;

  const CardDesign({Key? key, required this.image, required this.text, this.onFavoriteChanged, required this.rate}) : super(key: key);

  @override
  _CardDesignState createState() => _CardDesignState();
}

class _CardDesignState extends State<CardDesign> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: SizedBox(
        height: 220.0,
        width: 140.0,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.0),
                child: Stack(
                  children: [
                    widget.image,
                    Positioned(
                      top: 2.0,
                      right: 5.0,
                      child: IconButton(
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.white, // Change color to red if it's a favorite
                        ),
                        onPressed: () {
                          setState(() {
                            isFavorite = !isFavorite;
                          });
                          if (widget.onFavoriteChanged != null) {
                            widget.onFavoriteChanged!();
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                widget.text,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Montserrat',
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Image.asset('images/rupeeIcon.png'),
                  const SizedBox(width: 10),
                   Text(
                   widget.rate,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Montserrat',
                      fontSize: 17,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}






// import 'package:flutter/material.dart';
//
// class CardDesign extends StatefulWidget {
//   final Image image;
//   final String text;
//   final String rate;
//   final VoidCallback? onFavoriteChanged;
//
//   const CardDesign({
//     Key? key,
//     required this.image,
//     required this.text,
//     this.onFavoriteChanged,
//     required this.rate,
//   }) : super(key: key);
//
//   @override
//   _CardDesignState createState() => _CardDesignState();
// }
//
// class _CardDesignState extends State<CardDesign> {
//   bool isFavorite = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       child: Card(
//         elevation: 5,
//         child: SizedBox(
//           height: 400,
//           width: 175.0,
//           child: Padding(
//             padding: const EdgeInsets.all(10.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(10.0),
//                   child: Stack(
//                     children: [
//                       widget.image,
//                       Positioned(
//                         top: 2.0,
//                         right: 5.0,
//                         child: IconButton(
//                           icon: Icon(
//                             isFavorite ? Icons.favorite : Icons.favorite_border,
//                             color: isFavorite ? Colors.red : Colors.white,
//                           ),
//                           onPressed: () {
//                             setState(() {
//                               isFavorite = !isFavorite;
//                             });
//                             if (widget.onFavoriteChanged != null) {
//                               widget.onFavoriteChanged!();
//                             }
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Text(
//                   widget.text,
//                   style: const TextStyle(
//                     color: Colors.black,
//                     fontWeight: FontWeight.w600,
//                     fontFamily: 'Montserrat',
//                     fontSize: 20,
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Row(
//                   children: [
//                     Image.asset('images/rupeeIcon.png'),
//                     const SizedBox(width: 10),
//                     Text(
//                       widget.rate,
//                       style: const TextStyle(
//                         color: Colors.black,
//                         fontWeight: FontWeight.w600,
//                         fontFamily: 'Montserrat',
//                         fontSize: 20,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }