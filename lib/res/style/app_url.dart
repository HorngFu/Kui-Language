
class AppUrl{



  static const schedules = '/api/schedule';
  static const schedulesAll = '/api/get-all-schedule';

  static const event = '/api/get-all-event-day?';
  static var loginUrl = "/api/auth/login";
  static var registerUrl = "/api/auth/register";

  static scheduleId(int index){
    return 'schedule/$index';
  }

}