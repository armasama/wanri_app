import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:wanriteyo/controllers/HomeController.dart';


HomeController _homeController = Get.find();

// api key= 07f50b05cafbd2eb2cd5914dbeef421e
//app id=ca142943




//api de base
/* Future<Map<dynamic, dynamic>> GetRecipes(String keyword) async {
  var url = Uri.parse(
      'https://api.edamam.com/api/recipes/v2?type=public&q=$keyword&app_id=253c3edc&app_key=4344d3401f66d8bbfe3548508eefd57e&ingr=8${GetDiet()}${GetHealth()}');
  var response =
      await http.get(url, headers: {'Content-Type': "application/json"});

  print(response.body);

  return jsonDecode(response.body);
} */



Future<Map<dynamic, dynamic>> GetRecipesByUri(String uri) async {
  var url = Uri.parse(uri);
  var response =
      await http.get(url, headers: {'Content-Type': "application/json"});

  print(response.body);

  return jsonDecode(response.body);
}

//api de base
/* Future<Map<dynamic, dynamic>> GetRandomRecipes() async {
  var url = Uri.parse(
      'https://api.edamam.com/api/recipes/v2?random=true&type=public&app_id=253c3edc&app_key=4344d3401f66d8bbfe3548508eefd57e&ingr=8${GetDiet()}${GetHealth()}');
  var response =
      await http.get(url, headers: {'Content-Type': "application/json"});

  print(response.body);

  return jsonDecode(response.body);
} */




