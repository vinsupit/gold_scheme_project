// import 'package:flutter/material.dart';
// import 'package:gold_scheme_project/screens/home/api/api_services.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:gold_scheme_project/const.dart';
// import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
//
// enum AllItemState { initial, loading, failed, success }
//
// class CategoryButtons extends StatefulWidget {
//   static String? id;
//   final void Function(String id)? onCategorySelected;
//
//   const CategoryButtons({Key? key,  this.onCategorySelected})
//       : super(key: key);
//
//   @override
//   State<CategoryButtons> createState() => _CategoryButtonsState();
// }
//
// class _CategoryButtonsState extends State<CategoryButtons> {
//   int _selectedButtonIndex = 1;
//   List<String> _categories = [];
//   List<String> _ids = [];
//   bool _isLoading = true;
//   String? _errorMessage;
//   GoldRateApiMethod homeApiMethod=GoldRateApiMethod();
//   @override
//   void initState() {
//     super.initState();
//     _fetchPostCategories();
//   }
//
//   Future<void> _fetchPostCategories() async {
//     try {
//       final response = await http.post(
//         Uri.parse('$baseUrl/category/${ShopNamePage.id}'), // Use widget.companyid
//       );
//       if (response.statusCode == 200) {
//         final List<dynamic> data = json.decode(response.body);
//         if (data.isNotEmpty) {
//           setState(() {
//             _categories = data
//                 .map((category) => category['category_name'].toString())
//                 .toList();
//             _ids =
//                 data.map((category) => category['id'].toString()).toList();
//             _isLoading = false;
//           });
//         } else {
//           setState(() {
//             _errorMessage = "No categories found.";
//             _isLoading = false;
//           });
//         }
//       } else {
//         setState(() {
//           _errorMessage = 'Failed to load categories: Server error.';
//           _isLoading = false;
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _errorMessage = 'Failed to load categories: ${e.toString()}';
//         _isLoading = false;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (_isLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }
//     if (_errorMessage != null) {
//       return Center(child: Text(_errorMessage!));
//     }
//
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       physics: const ScrollPhysics(),
//       child: Row(
//         children: _buildButtons(),
//       ),
//     );
//   }
//
//   List<Widget> _buildButtons() {
//     return _categories.asMap().entries.map((entry) {
//       final index = entry.key;
//       final category = entry.value;
//       //CategoryButtons.id ="3";
//       CategoryButtons.id = _ids[index];
//       debugPrint('category  ${CategoryButtons.id}');
//       return Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10),
//         child: _buildButton(category, CategoryButtons.id ?? "", index),
//       );
//     }).toList();
//   }
//
//   Widget _buildButton(String text, String id, int index) {
//     return Container(
//       decoration: BoxDecoration(
//         color: _selectedButtonIndex == index
//             ? const Color(0XFF67bf95)
//             : const Color(0XFFFF9300),
//         borderRadius: const BorderRadius.all(Radius.circular(30)),
//       ),
//       width: 124,
//       height: 42,
//       child: MaterialButton(
//         onPressed: () {
//           print('fetchitem');
//           setState(() {
//             _selectedButtonIndex = index;
//           });
//           homeApiMethod.getItemData();
//           if (widget.onCategorySelected != null) {
//             widget.onCategorySelected!(id);
//           }
//         },
//         shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.all(Radius.circular(80.0)),
//         ),
//         child: Text(
//           text,
//           style: const TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.w600,
//             fontFamily: 'Montserrat',
//             fontSize: 18,
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/home/api/api_services.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';

enum AllItemState { initial, loading, failed, success }

class CategoryButtons extends StatefulWidget {
  static String? categoryId;
  final void Function(String id)? onCategorySelected;

  const CategoryButtons({Key? key, this.onCategorySelected}) : super(key: key);

  @override
  State<CategoryButtons> createState() => _CategoryButtonsState();
}

class _CategoryButtonsState extends State<CategoryButtons> {
  int _selectedButtonIndex = 1;
  List<String> _categories = [];
  List<String> _ids = [];
  bool _isLoading = true;
  String? _errorMessage;
  GoldRateApiMethod homeApiMethod = GoldRateApiMethod();

  @override
  void initState() {
    super.initState();
    _fetchPostCategories();
  }

  Future<void> _fetchPostCategories() async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/category/${ShopNamePage.id}'),
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        if (data.isNotEmpty) {
          setState(() {
            _categories = data
                .map((category) => category['category_name'].toString())
                .toList();
            _ids = data.map((category) => category['id'].toString()).toList();
            _isLoading = false;
          });
        } else {
          setState(() {
            _errorMessage = "No categories found.";
            _isLoading = false;
          });
        }
      } else {
        setState(() {
          _errorMessage = 'Failed to load categories: Server error.';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to load categories: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return Center(child: Text(_errorMessage!));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const ScrollPhysics(),
      child: Row(
        children: _buildButtons(),
      ),
    );
  }

  List<Widget> _buildButtons() {
    return _categories.asMap().entries.map((entry) {
      final index = entry.key;
      final category = entry.value;
      CategoryButtons.categoryId = _ids[index];
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: _buildButton(category, CategoryButtons.categoryId ?? "2", index),
      );
    }).toList();
  }

  Widget _buildButton(String text, String id, int index) {
    return Container(
      decoration: BoxDecoration(
        color: _selectedButtonIndex == index
            ? const Color(0XFF67bf95)
            : const Color(0XFFFF9300),
        borderRadius: const BorderRadius.all(Radius.circular(30)),
      ),
      width: 124,
      height: 42,
      child: MaterialButton(
        onPressed: () {
          print('fetchitem');
          setState(() {
            _selectedButtonIndex = index;

          });
          homeApiMethod.getItemData(id);
          debugPrint('id $id');
          if (widget.onCategorySelected != null) {
            widget.onCategorySelected!(id);
          }
        },
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(80.0)),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontFamily: 'Montserrat',
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}