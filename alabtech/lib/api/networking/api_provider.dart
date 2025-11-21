import 'dart:io';
import 'package:dio/dio.dart';
import '../../screens/constance/url.dart';
import 'custom_expection.dart';

class ApiProvider {
  Dio _dio =  Dio();

  String _baseurl = "";
  ApiProvider() {
    _baseurl = ConstanceUrl.baseUrl;
    intDio();
  }

  Future<dynamic> call(String method, String url, dynamic data) async {
    Response? response;
    var responseJson;

    try {
      switch (method) {
        case 'GET':
          response = await _dio.get(_baseurl + url);
          break;
        case 'POST':
          response = await _dio.post(_baseurl + url, data: data);
          break;
        case 'PUT':
          response = await _dio.put(_baseurl + url, data: data);
          break;
        case 'DELETE':
          response = await _dio.delete(_baseurl + url);
          break;
      }

      responseJson = _response(_baseurl + url, response, method, url, data);
    } on DioException catch (e) {
      response = e.response;
      responseJson = _response(_baseurl + url, response, method, url, data);
    }
    on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  void intDio() {
    _dio = Dio();

    _dio.options.headers[HttpHeaders.acceptHeader] = "application/json";
    _dio.options.headers[HttpHeaders.contentTypeHeader] = "application/json";
  }


  dynamic _response(String url, Response? response, String method,
      String api_url, dynamic data) {
    switch (response?.statusCode) {
      case 200:
        return response;
      case 201:
        return response;
      case 400:
        return response;
      case 401:
        return response;
      case 403:
        return response;
      case 404:
        return response;
      case 500:
        return response;
      case 503:
        return response;
      default:
        throw FetchDataException(
            'Error occured while Communication with Server with StatusCode : ${response?.statusCode}');
    }
  }
}
