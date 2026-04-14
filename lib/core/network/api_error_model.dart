class ApiErrorModel {
  String? message;
  String? responseCode;
  String? responseDescription;
  String? success;

  ApiErrorModel({
    this.message,
    this.responseCode,
    this.responseDescription,
    this.success,
  });

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) => ApiErrorModel(
      responseDescription: json["response_description"],
      responseCode: json["response_code"],
      message: json["message"],
      success: json["success"]);
}
