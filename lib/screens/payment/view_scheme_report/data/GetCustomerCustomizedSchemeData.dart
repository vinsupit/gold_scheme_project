/// total_scheme : {"id":1,"plan":"sample","plan_duration":6,"date":"2024-04-18","status":0,"company_id":1,"created_at":"2024-04-18T13:53:25.000000Z","updated_at":"2024-04-18T13:53:25.000000Z","scheme_amount":5000}
/// customized_payments : [{"id":3,"customer_id":"test-11","customer_name":"abiya","mobile":9894738676,"scheme_name":"sample","scheme_start":"2024-04-29","scheme_end":"2025-03-29","total_amount":2500,"paid_amount":2500,"pay_mode":"online","ref_no":3456789,"pay_date":"2024-04-29","pay_time":1,"status":0,"created_at":"2024-04-29T00:00:00.000000Z","updated_at":"2024-04-29T00:00:00.000000Z","gram":"0.78","company_id":1,"rate":3200,"scheme_amount":2000,"cus_id":25,"api_status":1,"scheme_id":1},{"id":4,"customer_id":"test-11","customer_name":"abiya","mobile":9894738676,"scheme_name":"sample","scheme_start":"2024-04-29","scheme_end":"2025-03-29","total_amount":2300,"paid_amount":2300,"pay_mode":"online","ref_no":123456789,"pay_date":"2024-04-29","pay_time":1,"status":0,"created_at":"2024-04-29T00:00:00.000000Z","updated_at":"2024-04-29T00:00:00.000000Z","gram":"0.72","company_id":1,"rate":3200,"scheme_amount":2000,"cus_id":25,"api_status":1,"scheme_id":1}]
/// min_amount : 2000

class GetCustomerCustomizedSchemeData {
  GetCustomerCustomizedSchemeData({
    this.totalScheme,
    this.customizedPayments,
    this.minAmount,});

  GetCustomerCustomizedSchemeData.fromJson(dynamic json) {
    totalScheme = json['total_scheme'] != null ? TotalScheme.fromJson(json['total_scheme']) : null;
    if (json['customized_payments'] != null) {
      customizedPayments = [];
      json['customized_payments'].forEach((v) {
        customizedPayments?.add(CustomizedPayments.fromJson(v));
      });
    }
    minAmount = json['min_amount'];
  }
  TotalScheme? totalScheme;
  List<CustomizedPayments>? customizedPayments;
  num? minAmount;
  GetCustomerCustomizedSchemeData copyWith({  TotalScheme? totalScheme,
    List<CustomizedPayments>? customizedPayments,
    num? minAmount,
  }) => GetCustomerCustomizedSchemeData(  totalScheme: totalScheme ?? this.totalScheme,
    customizedPayments: customizedPayments ?? this.customizedPayments,
    minAmount: minAmount ?? this.minAmount,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (totalScheme != null) {
      map['total_scheme'] = totalScheme?.toJson();
    }
    if (customizedPayments != null) {
      map['customized_payments'] = customizedPayments?.map((v) => v.toJson()).toList();
    }
    map['min_amount'] = minAmount;
    return map;
  }

}

/// id : 3
/// customer_id : "test-11"
/// customer_name : "abiya"
/// mobile : 9894738676
/// scheme_name : "sample"
/// scheme_start : "2024-04-29"
/// scheme_end : "2025-03-29"
/// total_amount : 2500
/// paid_amount : 2500
/// pay_mode : "online"
/// ref_no : 3456789
/// pay_date : "2024-04-29"
/// pay_time : 1
/// status : 0
/// created_at : "2024-04-29T00:00:00.000000Z"
/// updated_at : "2024-04-29T00:00:00.000000Z"
/// gram : "0.78"
/// company_id : 1
/// rate : 3200
/// scheme_amount : 2000
/// cus_id : 25
/// api_status : 1
/// scheme_id : 1

class CustomizedPayments {
  CustomizedPayments({
    this.id,
    this.customerId,
    this.customerName,
    this.mobile,
    this.schemeName,
    this.schemeStart,
    this.schemeEnd,
    this.totalAmount,
    this.paidAmount,
    this.payMode,
    this.refNo,
    this.payDate,
    this.payTime,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.gram,
    this.companyId,
    this.rate,
    this.schemeAmount,
    this.cusId,
    this.apiStatus,
    this.schemeId,});

  CustomizedPayments.fromJson(dynamic json) {
    id = json['id'];
    customerId = json['customer_id'];
    customerName = json['customer_name'];
    mobile = json['mobile'];
    schemeName = json['scheme_name'];
    schemeStart = json['scheme_start'];
    schemeEnd = json['scheme_end'];
    totalAmount = json['total_amount'];
    paidAmount = json['paid_amount'];
    payMode = json['pay_mode'];
    refNo = json['ref_no'];
    payDate = json['pay_date'];
    payTime = json['pay_time'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    gram = json['gram'];
    companyId = json['company_id'];
    rate = json['rate'];
    schemeAmount = json['scheme_amount'];
    cusId = json['cus_id'];
    apiStatus = json['api_status'];
    schemeId = json['scheme_id'];
  }
  num? id;
  String? customerId;
  String? customerName;
  num? mobile;
  String? schemeName;
  String? schemeStart;
  String? schemeEnd;
  num? totalAmount;
  num? paidAmount;
  String? payMode;
  num? refNo;
  String? payDate;
  num? payTime;
  num? status;
  String? createdAt;
  String? updatedAt;
  String? gram;
  num? companyId;
  num? rate;
  num? schemeAmount;
  num? cusId;
  num? apiStatus;
  num? schemeId;
  CustomizedPayments copyWith({  num? id,
    String? customerId,
    String? customerName,
    num? mobile,
    String? schemeName,
    String? schemeStart,
    String? schemeEnd,
    num? totalAmount,
    num? paidAmount,
    String? payMode,
    num? refNo,
    String? payDate,
    num? payTime,
    num? status,
    String? createdAt,
    String? updatedAt,
    String? gram,
    num? companyId,
    num? rate,
    num? schemeAmount,
    num? cusId,
    num? apiStatus,
    num? schemeId,
  }) => CustomizedPayments(  id: id ?? this.id,
    customerId: customerId ?? this.customerId,
    customerName: customerName ?? this.customerName,
    mobile: mobile ?? this.mobile,
    schemeName: schemeName ?? this.schemeName,
    schemeStart: schemeStart ?? this.schemeStart,
    schemeEnd: schemeEnd ?? this.schemeEnd,
    totalAmount: totalAmount ?? this.totalAmount,
    paidAmount: paidAmount ?? this.paidAmount,
    payMode: payMode ?? this.payMode,
    refNo: refNo ?? this.refNo,
    payDate: payDate ?? this.payDate,
    payTime: payTime ?? this.payTime,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    gram: gram ?? this.gram,
    companyId: companyId ?? this.companyId,
    rate: rate ?? this.rate,
    schemeAmount: schemeAmount ?? this.schemeAmount,
    cusId: cusId ?? this.cusId,
    apiStatus: apiStatus ?? this.apiStatus,
    schemeId: schemeId ?? this.schemeId,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['customer_id'] = customerId;
    map['customer_name'] = customerName;
    map['mobile'] = mobile;
    map['scheme_name'] = schemeName;
    map['scheme_start'] = schemeStart;
    map['scheme_end'] = schemeEnd;
    map['total_amount'] = totalAmount;
    map['paid_amount'] = paidAmount;
    map['pay_mode'] = payMode;
    map['ref_no'] = refNo;
    map['pay_date'] = payDate;
    map['pay_time'] = payTime;
    map['status'] = status;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['gram'] = gram;
    map['company_id'] = companyId;
    map['rate'] = rate;
    map['scheme_amount'] = schemeAmount;
    map['cus_id'] = cusId;
    map['api_status'] = apiStatus;
    map['scheme_id'] = schemeId;
    return map;
  }

}

/// id : 1
/// plan : "sample"
/// plan_duration : 6
/// date : "2024-04-18"
/// status : 0
/// company_id : 1
/// created_at : "2024-04-18T13:53:25.000000Z"
/// updated_at : "2024-04-18T13:53:25.000000Z"
/// scheme_amount : 5000

class TotalScheme {
  TotalScheme({
    this.id,
    this.plan,
    this.planDuration,
    this.date,
    this.status,
    this.companyId,
    this.createdAt,
    this.updatedAt,
    this.schemeAmount,});

  TotalScheme.fromJson(dynamic json) {
    id = json['id'];
    plan = json['plan'];
    planDuration = json['plan_duration'];
    date = json['date'];
    status = json['status'];
    companyId = json['company_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    schemeAmount = json['scheme_amount'];
  }
  num? id;
  String? plan;
  num? planDuration;
  String? date;
  num? status;
  num? companyId;
  String? createdAt;
  String? updatedAt;
  num? schemeAmount;
  TotalScheme copyWith({  num? id,
    String? plan,
    num? planDuration,
    String? date,
    num? status,
    num? companyId,
    String? createdAt,
    String? updatedAt,
    num? schemeAmount,
  }) => TotalScheme(  id: id ?? this.id,
    plan: plan ?? this.plan,
    planDuration: planDuration ?? this.planDuration,
    date: date ?? this.date,
    status: status ?? this.status,
    companyId: companyId ?? this.companyId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    schemeAmount: schemeAmount ?? this.schemeAmount,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['plan'] = plan;
    map['plan_duration'] = planDuration;
    map['date'] = date;
    map['status'] = status;
    map['company_id'] = companyId;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['scheme_amount'] = schemeAmount;
    return map;
  }

}
