import 'dart:math';

import 'package:figmaui/utils/app_url.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:convert';

import '../model/http_get_model.dart';

class get_request_from_api extends StatefulWidget {
  const get_request_from_api({super.key});

  @override
  State<get_request_from_api> createState() => _get_request_from_apiState();
}

class _get_request_from_apiState extends State<get_request_from_api> {
  String gerResult = "";
  List<get_request_model> getdata_from_request = [];
  bool isLoading = true;
  String errorMessage = '';
  get http => null;

  @override
  void initState() {
    // TODO: implement deactivate
    super.initState();
    fetchCategories();
  }

 Future<void>  fetchCategories() async {
   final url = Uri.parse(AppUrl.get_url);
    try {
      final response = await http.get(url);
      if (response.statsCode == 200){
         final List data = jsonDecode(response.body);
         getdata_from_request  = data.map((e) => get_request_model.fromJson(e)).toList();
        /// final user = getdata_from_request['name'];
         print('Data from api');
         print(getdata_from_request.first);
         print(getdata_from_request.last);
      }
      else {
        errorMessage = 'Failed to load model data';
      }
    }
    catch(e) {
      errorMessage = 'Something went wrong';
    }
    setState(() {
isLoading = false;
    });
 }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: Text('GET DATA'),),
    );
  }
}
