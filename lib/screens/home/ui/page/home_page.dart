import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/home/api/api_services.dart';
import 'package:gold_scheme_project/screens/home/data/GetCategoryData.dart';
import 'package:gold_scheme_project/screens/home/data/GetItemsData.dart';
import 'package:gold_scheme_project/screens/home/data/GetgoldRate.dart';
import 'package:gold_scheme_project/screens/home/ui/widget/button_design.dart';
import 'package:gold_scheme_project/screens/home/ui/widget/card_design.dart';
import 'package:gold_scheme_project/screens/home/ui/widget/join_now_deign.dart';
import 'package:gold_scheme_project/screens/home/ui/widget/rate_design.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
import 'package:gold_scheme_project/widgets/slider.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  final void Function(int) onNavigationSelected;
  const HomePage({super.key, required this.onNavigationSelected});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? rateForPeriod1;
  String? rateForPeriod2;
  String? silverRatePeriod1;
  String? silverRatePeriod2;
  bool _isLoading = false;

  GoldRateApiMethod goldRateApiMethod = GoldRateApiMethod();

  Future<void> getGoldRates() async {
    setState(() {
      _isLoading = true;
    });
    try {
      List<GetgoldRate> data = await goldRateApiMethod.getGoldRate();
      setState(() {
        for (var goldRate in data) {
          if (goldRate.period == "1") {
            setState(() {
              rateForPeriod1 = goldRate.rate!.toString();
              silverRatePeriod1 = goldRate.silverRate!.toString();
            });
          } else if (goldRate.period == "2") {
            setState(() {
              rateForPeriod2 = goldRate.rate!.toString();
              silverRatePeriod2 = goldRate.silverRate!.toString();
            });
          }
        }
      });
      debugPrint('Rate for period 1: $rateForPeriod1');
      debugPrint('Rate for period 2: $rateForPeriod2');
    } catch (e) {
      debugPrint('Error: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  final List<String> _categoryNames = [];
  final List<Color> _buttonColors = [const Color(0XFF67bf95)];
  final List<String> _categoryIds = [];

  Future<void> _fetchCategoryNames() async {
    try {
      List<GetCategoryData> categories = await getCategories();
      setState(() {
        _categoryNames.clear();
        _categoryIds.clear();
        for (var category in categories) {
          _categoryNames.add(category.categoryName ?? "");
          _categoryIds.add(category.id.toString());
        }

        if (_categoryIds.isNotEmpty) {
          _fetchCategoryItems(_categoryIds[0]);
        }
      });
    } catch (e) {
      debugPrint("Error fetching category data: $e");
    }
  }

  String? _selectedCategoryId;
  Future<List<GetCategoryData>> getCategories() async {
    try {
      String url = '$baseUrl/category/${ShopNamePage.id}';
      http.Response response = await http.post(Uri.parse(url));
      if (response.statusCode == 200) {
        debugPrint('Category API Success');
        debugPrint('Response body: ${response.body}');
        List<dynamic> responseData = json.decode(response.body);
        List<GetCategoryData> categories = responseData
            .map((category) => GetCategoryData.fromJson(category))
            .toList();
        return categories;
      } else {
        debugPrint('Failed with status code: ${response.statusCode}');
        debugPrint('Response body: ${response.body}');
        return [];
      }
    } catch (e) {
      debugPrint('Error: $e');
      return [];
    }
  }

  Future<List<GetItemsData>> getCategoryItems(String categoryId) async {
    late List<GetItemsData> result;
    try {
      String url = '$baseUrl/item/$categoryId';
      http.Response response = await http.post(Uri.parse(url));
      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        result = List<GetItemsData>.from(
            responseData.map((item) => GetItemsData.fromJson(item)));
        debugPrint('API call successful for category ID: $categoryId');
      } else {
        debugPrint('Failed to fetch data for category ID: $categoryId');
        debugPrint('Status code: ${response.statusCode}');
        debugPrint('Response body: ${response.body}');
        throw Exception('Failed to fetch data for category ID: $categoryId');
      }
    } catch (e) {
      debugPrint('Error fetching data for category ID: $categoryId');
      debugPrint('Error: $e');
      throw Exception('Error fetching data for category ID: $categoryId');
    }
    return result;
  }

  List<GetItemsData> _selectedItems = [];

  void _fetchCategoryItems(String categoryId) {
    getCategoryItems(categoryId).then((List<GetItemsData> items) {
      setState(() {
        _selectedItems = items;
      });
    }).catchError((error) {
      debugPrint('Error fetching items: $error');
    });
  }

  @override
  void initState() {
    super.initState();
    getGoldRates();
    _fetchCategoryNames();
    // GetGoldRate();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 25.0, horizontal: 15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                const SliderDesign(),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _isLoading == true
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : RateDesign(
                            text: 'Today’s Gold Rate',
                            morningRate: rateForPeriod1 != null
                                ? '₹ $rateForPeriod1'
                                : 'Not Updated',
                            eveningRate: rateForPeriod2 != null
                                ? '₹ $rateForPeriod2'
                                : 'Not Updated',
                            color: const Color(0XFFDD8500),
                            image: Image.asset(
                              'images/gold-necklaces.png',
                              fit: BoxFit.fill,
                            ),
                          ),
                    // const SizedBox(
                    //   width: 5,
                    // ),
                    // RateDesign(
                    //   text: 'Today’s Silver Rate',
                    //   morningRate: silverRatePeriod1 != null
                    //       ? '₹ $silverRatePeriod1'
                    //       : 'Not Updated',
                    //   eveningRate: silverRatePeriod2 != null
                    //       ? '₹ $silverRatePeriod2'
                    //       : 'Not Updated',
                    //   color: const Color(0XFF797979),
                    //   image: Image.asset('images/silver-necklace.png'),
                    // ),
                  ],
                ),
                const SizedBox(height: 10),
                JoinNow(onNavigationSelected1: widget.onNavigationSelected),
                const SizedBox(height: 10),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Explore Categories :',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                        color: Color(0XFF666666),
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'More',
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color(0XFF666666),
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: Color(0XFF666666),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(
                      _categoryNames.length,
                      (index) => Buttons(
                        text: _categoryNames[index],
                        color: _getColorForButton(index),
                        ontap: () {
                          _updateButtonColors(index);
                          _selectedCategoryId = _categoryIds[index];
                          getCategoryItems(_selectedCategoryId.toString());
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                _selectedItems.isNotEmpty
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: List.generate(
                              _selectedItems.length,
                              (index) => CardDesign(
                                key: UniqueKey(),
                                image: Image.network(
                                  _selectedItems[index].imageUrl ?? '',
                                  fit: BoxFit.cover,
                                ),
                                text:
                                    _selectedItems[index].item?.itemName ?? '',
                                rate: _selectedItems[index]
                                        .item
                                        ?.price
                                        .toString() ??
                                    "",
                              ),
                            ),
                          ),
                        ],
                      )
                    : const SizedBox()
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getColorForButton(int index) {
    if (index >= 0 && index < _buttonColors.length) {
      return _buttonColors[index];
    }
    return const Color(0XFFFF9300);
  }

  void _updateButtonColors(int selectedIndex) {
    setState(() {
      if (_buttonColors.length <= selectedIndex) {
        _buttonColors.addAll(List.filled(
            selectedIndex - _buttonColors.length + 1, const Color(0XFF67bf95)));
      }
      _buttonColors[selectedIndex] = const Color(0XFF67bf95);
      for (int i = 0; i < _buttonColors.length; i++) {
        if (i != selectedIndex) {
          _buttonColors[i] = const Color(0XFFFFA500);
        }
      }
    });

    _selectedCategoryId = _categoryIds[selectedIndex];
    getCategoryItems(_selectedCategoryId.toString())
        .then((List<GetItemsData> items) {
      setState(() {
        _selectedItems = items;
      });
    }).catchError((error) {
      debugPrint('Error fetching items: $error');
    });
  }
}
