/// total_scheme : {"id":1,"plan":"sample","plan_duration":6,"date":"2024-04-18","status":0,"company_id":1,"created_at":"2024-04-18T13:53:25.000000Z","updated_at":"2024-04-18T13:53:25.000000Z","scheme_amount":5000}
/// fixed_payments : [{"id":8,"customer_id":"test-9","cus_name":"abiiiiiii","mobile":9894738676,"scheme_name":"sample","scheme_amount":5000,"duriation_month":6,"payment_mode":"online","ref_no":1234567890,"paid_date":"2024-04-29","paid_time":1,"status":0,"created_at":"2024-04-29T07:28:18.000000Z","updated_at":"2024-04-29T07:28:18.000000Z","gram":"1.56","company_id":1,"rate":3200,"paid_amount":5000,"fixed_installment":1,"cus_id":23,"api_status":1,"scheme_id":1},{"id":10,"customer_id":"test-9","cus_name":"abiiiiiii","mobile":9894738676,"scheme_name":"sample","scheme_amount":5000,"duriation_month":6,"payment_mode":"online","ref_no":9876543,"paid_date":"2024-05-29","paid_time":1,"status":0,"created_at":"2024-04-29T07:59:56.000000Z","updated_at":"2024-04-29T07:59:56.000000Z","gram":"1.56","company_id":1,"rate":3200,"paid_amount":5000,"fixed_installment":1,"cus_id":23,"api_status":1,"scheme_id":1},{"id":11,"customer_id":"test-9","cus_name":"abiiiiiii","mobile":9894738676,"scheme_name":"sample","scheme_amount":5000,"duriation_month":6,"payment_mode":"online","ref_no":12345678,"paid_date":"2024-06-29","paid_time":1,"status":0,"created_at":"2024-04-29T08:00:19.000000Z","updated_at":"2024-04-29T08:00:19.000000Z","gram":"1.56","company_id":1,"rate":3200,"paid_amount":5000,"fixed_installment":1,"cus_id":23,"api_status":1,"scheme_id":1},{"id":12,"customer_id":"test-9","cus_name":"abiiiiiii","mobile":9894738676,"scheme_name":"sample","scheme_amount":5000,"duriation_month":6,"payment_mode":"online","ref_no":234567,"paid_date":"2024-07-29","paid_time":1,"status":0,"created_at":"2024-04-29T08:55:54.000000Z","updated_at":"2024-04-29T08:55:54.000000Z","gram":"1.56","company_id":1,"rate":3200,"paid_amount":5000,"fixed_installment":1,"cus_id":23,"api_status":1,"scheme_id":1}]

class GetCustomerFixedSchemeData {
  GetCustomerFixedSchemeData({
    this.totalScheme,
    this.fixedPayments,});

  GetCustomerFixedSchemeData.fromJson(dynamic json) {
    totalScheme = json['total_scheme'] != null ? TotalScheme.fromJson(json['total_scheme']) : null;
    if (json['fixed_payments'] != null) {
      fixedPayments = [];
      json['fixed_payments'].forEach((v) {
        fixedPayments?.add(FixedPayments.fromJson(v));
      });
    }
  }
  TotalScheme? totalScheme;
  List<FixedPayments>? fixedPayments;
  GetCustomerFixedSchemeData copyWith({  TotalScheme? totalScheme,
    List<FixedPayments>? fixedPayments,
  }) => GetCustomerFixedSchemeData(  totalScheme: totalScheme ?? this.totalScheme,
    fixedPayments: fixedPayments ?? this.fixedPayments,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (totalScheme != null) {
      map['total_scheme'] = totalScheme?.toJson();
    }
    if (fixedPayments != null) {
      map['fixed_payments'] = fixedPayments?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 8
/// customer_id : "test-9"
/// cus_name : "abiiiiiii"
/// mobile : 9894738676
/// scheme_name : "sample"
/// scheme_amount : 5000
/// duriation_month : 6
/// payment_mode : "online"
/// ref_no : 1234567890
/// paid_date : "2024-04-29"
/// paid_time : 1
/// status : 0
/// created_at : "2024-04-29T07:28:18.000000Z"
/// updated_at : "2024-04-29T07:28:18.000000Z"
/// gram : "1.56"
/// company_id : 1
/// rate : 3200
/// paid_amount : 5000
/// fixed_installment : 1
/// cus_id : 23
/// api_status : 1
/// scheme_id : 1

class FixedPayments {
  FixedPayments({
    this.id,
    this.customerId,
    this.cusName,
    this.mobile,
    this.schemeName,
    this.schemeAmount,
    this.duriationMonth,
    this.paymentMode,
    this.refNo,
    this.paidDate,
    this.paidTime,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.gram,
    this.companyId,
    this.rate,
    this.paidAmount,
    this.fixedInstallment,
    this.cusId,
    this.apiStatus,
    this.schemeId,});

  FixedPayments.fromJson(dynamic json) {
    id = json['id'];
    customerId = json['customer_id'];
    cusName = json['cus_name'];
    mobile = json['mobile'];
    schemeName = json['scheme_name'];
    schemeAmount = json['scheme_amount'];
    duriationMonth = json['duriation_month'];
    paymentMode = json['payment_mode'];
    refNo = json['ref_no'];
    paidDate = json['paid_date'];
    paidTime = json['paid_time'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    gram = json['gram'];
    companyId = json['company_id'];
    rate = json['rate'];
    paidAmount = json['paid_amount'];
    fixedInstallment = json['fixed_installment'];
    cusId = json['cus_id'];
    apiStatus = json['api_status'];
    schemeId = json['scheme_id'];
  }
  num? id;
  String? customerId;
  String? cusName;
  num? mobile;
  String? schemeName;
  num? schemeAmount;
  num? duriationMonth;
  String? paymentMode;
  num? refNo;
  String? paidDate;
  num? paidTime;
  num? status;
  String? createdAt;
  String? updatedAt;
  String? gram;
  num? companyId;
  num? rate;
  num? paidAmount;
  num? fixedInstallment;
  num? cusId;
  num? apiStatus;
  num? schemeId;
  FixedPayments copyWith({  num? id,
    String? customerId,
    String? cusName,
    num? mobile,
    String? schemeName,
    num? schemeAmount,
    num? duriationMonth,
    String? paymentMode,
    num? refNo,
    String? paidDate,
    num? paidTime,
    num? status,
    String? createdAt,
    String? updatedAt,
    String? gram,
    num? companyId,
    num? rate,
    num? paidAmount,
    num? fixedInstallment,
    num? cusId,
    num? apiStatus,
    num? schemeId,
  }) => FixedPayments(  id: id ?? this.id,
    customerId: customerId ?? this.customerId,
    cusName: cusName ?? this.cusName,
    mobile: mobile ?? this.mobile,
    schemeName: schemeName ?? this.schemeName,
    schemeAmount: schemeAmount ?? this.schemeAmount,
    duriationMonth: duriationMonth ?? this.duriationMonth,
    paymentMode: paymentMode ?? this.paymentMode,
    refNo: refNo ?? this.refNo,
    paidDate: paidDate ?? this.paidDate,
    paidTime: paidTime ?? this.paidTime,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    gram: gram ?? this.gram,
    companyId: companyId ?? this.companyId,
    rate: rate ?? this.rate,
    paidAmount: paidAmount ?? this.paidAmount,
    fixedInstallment: fixedInstallment ?? this.fixedInstallment,
    cusId: cusId ?? this.cusId,
    apiStatus: apiStatus ?? this.apiStatus,
    schemeId: schemeId ?? this.schemeId,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['customer_id'] = customerId;
    map['cus_name'] = cusName;
    map['mobile'] = mobile;
    map['scheme_name'] = schemeName;
    map['scheme_amount'] = schemeAmount;
    map['duriation_month'] = duriationMonth;
    map['payment_mode'] = paymentMode;
    map['ref_no'] = refNo;
    map['paid_date'] = paidDate;
    map['paid_time'] = paidTime;
    map['status'] = status;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['gram'] = gram;
    map['company_id'] = companyId;
    map['rate'] = rate;
    map['paid_amount'] = paidAmount;
    map['fixed_installment'] = fixedInstallment;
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
