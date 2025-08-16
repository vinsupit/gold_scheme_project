

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:gold_scheme_project/const.dart';
import 'package:gold_scheme_project/screens/select_location/data/GetDistrictNameData.dart';
import 'package:http/http.dart' as http;

class DistrictNameApiMethod{
  Future<List<GetDistrictName>> getDistrictName() async {
    try {
      String url = '$baseUrl/district';
      http.Response response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        List<dynamic> responseData = json.decode(response.body);
        List<GetDistrictName> districtNamesList = responseData
            .map((json) => GetDistrictName.fromJson(json))
            .toList();
        return districtNamesList;
      } else {
        throw Exception('Failed to load district data');
      }
    } catch (e) {
      debugPrint(e.toString());
      throw Exception('Failed to load district data');
    }
  }

}