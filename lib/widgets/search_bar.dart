import 'package:flutter/material.dart';
class SearchBarDesign extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const SearchBarDesign({Key? key, required this.onChanged}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
        side: const BorderSide(color: Colors.white),
        // borderSide: BorderSide(color: Colors.white),// Same border radius as container
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),

          // Same border radius as card
        ),
        width: 400,
        child: TextField(
          onChanged: onChanged,
          cursorColor: Colors.black,
          decoration: InputDecoration(
            hintText: 'Search...',
            prefixIcon:  Theme(
              data: ThemeData(primaryColor: Colors.black), // Change the icon color here
              child: const Icon(Icons.search),
            ),
            border: OutlineInputBorder(
              borderRadius:
              BorderRadius.circular(25), // Border radius for the text field
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius:
              BorderRadius.circular(25), // Border radius for the text field
              borderSide:
              const BorderSide(color: Colors.white), // Change the color here
            ),
          ),
        ),
      ),
    );
  }
}


// SearchBarDesign(
// onChanged: (value) {
// setState(() {
// _searchTerm = value;
// });
// },
// ),