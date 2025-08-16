
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/shopName/data/GetShopNameData.dart';

import 'package:http/http.dart' as http;

class ShopApiMethod{
  final int? selectedOption;
  const ShopApiMethod({this.selectedOption,});

  Future<List<GetShopName>> getShopName() async {
    try {
      String url = '$baseUrl/getjewelshop/${ selectedOption}';
      http.Response response = await http.post(Uri.parse(url));
      debugPrint('districtNamesList ');
      if (response.statusCode == 200) {
        debugPrint('districtNamesList ');
        List<dynamic> responseData = json.decode(response.body);
        List<GetShopName> shopNamesList = responseData
            .map((json) => GetShopName.fromJson(json))
            .toList();
        debugPrint('districtNamesList $shopNamesList');
        return shopNamesList;
      } else {
        throw Exception('Failed to load shop data');
      }
    } catch (e) {
      debugPrint(e.toString());
      throw Exception('Failed');
    }
  }
}