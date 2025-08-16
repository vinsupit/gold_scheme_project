/// scheme_name : "demo"
/// scheme_type : 1
/// customer_code : "rejina-5"
/// customer_name : "kousik"
/// phone : 9629390529

class GetProfilePageResponse {
  GetProfilePageResponse({
    this.schemeName,
    this.schemeType,
    this.customerCode,
    this.customerName,
    this.phone,});

  GetProfilePageResponse.fromJson(dynamic json) {
    schemeName = json['scheme_name'];
    schemeType = json['scheme_type'];
    customerCode = json['customer_code'];
    customerName = json['customer_name'];
    phone = json['phone'];
  }
  String? schemeName;
  num? schemeType;
  String? customerCode;
  String? customerName;
  num? phone;
  GetProfilePageResponse copyWith({  String? schemeName,
    num? schemeType,
    String? customerCode,
    String? customerName,
    num? phone,
  }) => GetProfilePageResponse(  schemeName: schemeName ?? this.schemeName,
    schemeType: schemeType ?? this.schemeType,
    customerCode: customerCode ?? this.customerCode,
    customerName: customerName ?? this.customerName,
    phone: phone ?? this.phone,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['scheme_name'] = schemeName;
    map['scheme_type'] = schemeType;
    map['customer_code'] = customerCode;
    map['customer_name'] = customerName;
    map['phone'] = phone;
    return map;
  }

}