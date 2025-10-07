class ResponseModel<T> {
  final bool status;
  final T? data;
  final String? message;

  ResponseModel({required this.status, this.data, this.message});

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    return ResponseModel(
      status: json['status'] ?? false,
      data: json['data'],
      message: json['message'],
    );
  }
}
