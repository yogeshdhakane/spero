import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

import '../app_exception.dart';
import 'BaseApiServises.dart';

class NetworkApiServices extends BaseApiService {
  // GET API TOKEN URL BODY
  @override
  Future getGetApiResponse(String url, dynamic body, {String? token}) async {
    dynamic responseJson;
    try {
      final response = await http
          .post(
            Uri.parse(url),
            body: jsonEncode(body), // ✅ Encode body as JSON
            headers: {
              'Content-Type': 'application/json',
              if (token != null) 'Authorization': 'jwt $token',
            },
          )
          .timeout(const Duration(seconds: 10));

      print("Network Api Service Response : ${response.body}");
      responseJson = returnResponseMethod(response);
    } on TimeoutException {
      throw FeatchDataException('Time Out Exception');
    } on SocketException {
      throw FeatchDataException('No Internet Connection');
    }
    return responseJson;
  }

  // POST API FORM data use this post api Authentication
  @override
  Future getPostApiResponse(String url, dynamic body) async {
    dynamic responseJson;
    try {
      Response response = await http
          .post(Uri.parse(url), body: body)
          .timeout(const Duration(seconds: 10));
      // response body
      print("Network Api Service Response : ${response.body}");
      // class call returnResponse method
      responseJson = returnResponseMethod(response);
    } on SocketException {
      throw FeatchDataException('No Internet Connection');
    }
    return responseJson;
  }

  // PUT API jsonEncode body json data PROFILE
  @override
  Future getPatchApiResponse(String url, dynamic body, {String? token}) async {
    dynamic responseJson;
    try {
      final response = await http
          .put(
            Uri.parse(url),
            body: jsonEncode(body), // ✅ Encode body as JSON
            headers: {
              'Content-Type': 'application/json',
              if (token != null) 'Authorization': 'jwt $token',
            },
          )
          .timeout(const Duration(seconds: 20));

      print("Network Api Service PUT Response: ${response.body}");
      responseJson = returnResponseMethod(response);
    } on SocketException {
      throw FeatchDataException('No Internet Connection');
    } on TimeoutException {
      throw FeatchDataException('Request Timed Out');
    }
    return responseJson;
  }

  // URL GET API WITHOUT BODY DATA CARD DATA
  // @override
  // Future getGetApiUrlResponse(String url) async {
  //   dynamic responseJson;
  //   try {
  //     final response = await http
  //         .post(
  //           Uri.parse(url),
  //           headers: {
  //             'Content-Type': 'application/json',
  //           },
  //           body: jsonEncode({}), // Pass body params here if needed
  //         )
  //         .timeout(const Duration(seconds: 10));
  //     print("Network Api Service Response : ${response.body}");
  //     responseJson = returnResponseMethod(response);
  //   } on TimeoutException {
  //     throw FeatchDataException('Time Out Exception');
  //   } on SocketException {
  //     throw FeatchDataException('No Internet Connection');
  //   }
  //   return responseJson;
  // }
  @override
  Future getPostApiUrlResponse(String url) async {
    dynamic responseJson;
    try {
      final response = await http
          .post(Uri.parse(url))
          .timeout(const Duration(seconds: 10));

      print("✅ Status Code NetworkApiService: ${response.statusCode}");
      print("✅ Response Body NetworkApiService: ${response.body}");

      responseJson = returnResponseMethod(response);
    } on TimeoutException {
      throw FeatchDataException('Timeout occurred');
    } on SocketException {
      throw FeatchDataException('No Internet');
    }
    return responseJson;
  }

  // Handle Response Method for API Calls
  dynamic returnResponseMethod(http.Response response) {
    switch (response.statusCode) {
      case 102:
        throw AuthenticationFailedException(response.body.toString());
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 201:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        throw BadRequestException(response.body.toString());
      // url incorrect html page return
      case 404:
        throw UnauthorisedException(response.body.toString());
      case 500:
      default:
        throw FeatchDataException(
          'Error occured while Communication with Server with StatusCode : ${response.statusCode}',
        );
    }
  }
}
