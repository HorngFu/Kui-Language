import '../../res/style/app_url.dart';
import '../network/network_api_services.dart';


class AuthRepository {
  //This apiServices give access of this NetworkApiServices class
  NetworkApiServices apiServices = NetworkApiServices();



  Future<dynamic> loginApi(dynamic data) async {

    dynamic response = await apiServices.getPostLoginApiResponse(AppUrl.loginUrl, data);

    try {
      return response;
    } catch (e) {
      throw e;
    }
  }

  Future<dynamic> registrationApi(dynamic data) async {
    dynamic response = await apiServices.getPostLoginApiResponse(AppUrl.registerUrl, data);
    try {
      return response;
    } catch (e) {
      throw e;
    }
  }
}
