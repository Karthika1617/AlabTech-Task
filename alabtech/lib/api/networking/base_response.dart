class BaseResponse<T> {
  T? data;
  bool? status;
  String? message;
  Object? errorCode;
  Status? apistatus;
  String? token;
  String? totalcount;
  int? totalPages;
  int? totalRecords;

  Map<String, dynamic>? newdata;

  BaseResponse.loading(this.message) : apistatus = Status.LOADING;
  BaseResponse.completed(this.data) : apistatus = Status.COMPLETED;
  BaseResponse.error(this.message) : apistatus = Status.ERROR;

  BaseResponse.fromJsonMap(Map<String, dynamic> map) {
    data = map["data"];
    status = map["status"];
    message = map["message"];
    errorCode = map["errorCode"];
    token = map["token"];
    totalcount = map["totalcount"];
    totalPages = map["totalPages"];
    totalRecords = map["totalRecords"];
  }

  @override
  String toString() {
    return "Status : $status \n Message : $message \n Data : $data";
  }
}

enum Status { LOADING, COMPLETED, ERROR }
