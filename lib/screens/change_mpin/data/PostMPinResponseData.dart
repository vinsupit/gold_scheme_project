/// message : "OTP Send"
/// customer_id : 2

class PostMPinResponseData {
  PostMPinResponseData({
    this.message,
    this.customerId,});

  PostMPinResponseData.fromJson(dynamic json) {
    message = json['message'];
    customerId = json['customer_id'];
  }
  String? message;
  num? customerId;
  PostMPinResponseData copyWith({  String? message,
    num? customerId,
  }) => PostMPinResponseData(  message: message ?? this.message,
    customerId: customerId ?? this.customerId,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = message;
    map['customer_id'] = customerId;
    return map;
  }

}
