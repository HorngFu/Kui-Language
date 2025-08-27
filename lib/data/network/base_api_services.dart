
abstract class BaseApiServices {

  final String baseUrl = "https://dg.serc.gov.kh";

  Future<dynamic> getScheduleApiResponse(String url);

  Future<dynamic> getEventApiResponse(String url);

  Future<dynamic> getPostLoginApiResponse(String url, dynamic data);

}
