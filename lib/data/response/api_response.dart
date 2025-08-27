import 'package:Kui_Dictionary/data/response/status.dart';

class ApiResponse<T> {
  Status? status;
  String? message;
  T? data;

  ApiResponse(this.status, this.message, this.data);

  ApiResponse.loading() : status = Status.LOADING;
  ApiResponse.allWord(this.data) : status = Status.COMPLETED;
  ApiResponse.search(this.data) : status = Status.SEARCH;
  ApiResponse.recent(this.data) : status = Status.RECENT;
  ApiResponse.mark(this.data) : status = Status.MARK;
  ApiResponse.error(this.message) : status = Status.ERROR;



  @override
  String toString() {
    return "Status: $status \n Message:$message \n Data: $data";
  }
}