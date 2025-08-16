import 'dart:convert';

import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/home/data/GetCategoryData.dart';
import 'package:gold_scheme_project/screens/home/data/GetItemsData.dart';
import 'package:gold_scheme_project/screens/home/data/GetgoldRate.dart';
import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/home/ui/widget/button_page.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';
import 'package:http/http.dart' as http;

class GoldRateApiMethod {
  Future<List<GetgoldRate>> getGoldRate() async {
    try {
      http.Response response =
          await http.get(Uri.parse('$baseUrl/goldrate/${ShopNamePage.id}'));
      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body);
        // Check if responseData is a List<dynamic> or a String
        if (responseData is List) {
          List<GetgoldRate> goldRates =
              responseData.map((json) => GetgoldRate.fromJson(json)).toList();
          return goldRates;
        } else {
          debugPrint('Response Data: $responseData');
        }
      } else {
        debugPrint('Error : ${response.statusCode}');
      }
    } catch (e, stack) {
      debugPrint(e.toString());
      debugPrint(stack.toString());
    }
    return [];
  }

  Future<List<GetItemsData>> getItemData(String categoryId) async {
    try {
      http.Response response =
          await http.post(Uri.parse('$baseUrl/item/$categoryId'));
      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body);
        if (responseData is List) {
          List<GetItemsData> getItemsData =
              responseData.map((json) => GetItemsData.fromJson(json)).toList();
          return getItemsData;
        } else {
          debugPrint('Response Data: $responseData');
        }
      } else {
        debugPrint('Error : ${response.body}');
        debugPrint('Error : ${response.statusCode}');
      }
    } catch (e, stack) {
      debugPrint(e.toString());
      debugPrint(stack.toString());
    }
    return [];
  }

  Future<List<GetCategoryData>> getCategoryData(String categoryId) async {
    try {
      http.Response response = await http.post(Uri.parse('$baseUrl/item/2'));
      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body);
        if (responseData is List) {
          List<GetCategoryData> getCategoryData = responseData
              .map((json) => GetCategoryData.fromJson(json))
              .toList();
          return getCategoryData;
        } else {
          debugPrint('Response Data: $responseData');
        }
      } else {
        debugPrint('Error : ${response.body}');
        debugPrint('Error : ${response.statusCode}');
      }
    } catch (e, stack) {
      debugPrint(e.toString());
      debugPrint(stack.toString());
    }
    return [];
  }
}
