
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http ;
import '../../res/constant/String Constant.dart';
import '../app_exaceptions.dart';
import 'base_api_services.dart';

class NetworkApiServices extends BaseApiServices{
  dynamic responseJson;

  @override
  Future getScheduleApiResponse(String url ) async {

    Map<String, String> headers = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Authorization': 'bearer ${AppString.token}',
    };

    try{
      final response = await http.get(Uri.parse(baseUrl+url),headers: headers);
      responseJson = returnScheduleResponse(response);

    }on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }
  dynamic returnScheduleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:

      case 400:
        throw BadRequestException(response.body.toString());
      case 404:
        throw BadRequestException(response.body.toString());
      case 500:
        throw BadRequestException(response.body.toString());
      default:
        throw FetchDataException(
            "Error accourded while communicating with server with status code ${response.statusCode}");
    }
  }

  @override
  Future getPostLoginApiResponse(String url, dynamic data) async {

    Map<String, String> headers = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };

    dynamic responseJson;

    try {
      http.Response response = await http.post(Uri.parse(baseUrl+url),headers: headers, body: data).timeout(const Duration(seconds: 10));
      responseJson = returnResponseLogin(response);

    } on SocketException {
      throw FetchDataException("No Internet Connection");
    }
    return responseJson;
  }
  dynamic returnResponseLogin(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        throw BadRequestException(response.body.toString());
      case 404:
        throw BadRequestException(response.body.toString());
      case 500:
        throw BadRequestException(response.reasonPhrase.toString());
      default:
        throw FetchDataException(
            "Error accourded while communicating with server with status code ${response.statusCode}");
    }
  }

  @override
  Future getEventApiResponse(String url) async {

    Map<String, String> headers = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Authorization': 'bearer ${AppString.token}',
    };

    try{
      final response = await http.get(Uri.parse(baseUrl+url),headers: headers);
      responseJson = returnEventResponse(response);

    }on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }
  dynamic returnEventResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:



      case 400:
        throw BadRequestException(response.body.toString());
      case 404:
        throw BadRequestException(response.body.toString());
      case 500:
        throw BadRequestException(response.body.toString());
      default:
        throw FetchDataException(
            "Error accourded while communicating with server with status code ${response.statusCode}");
    }
  }

}