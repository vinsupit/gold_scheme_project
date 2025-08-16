/// id : 1
/// customer_id : "rejina-2"
/// customer_name : "kousik"
/// mobile : 123403456789
/// scheme_name : "test"
/// scheme_start : "2024-04-09"
/// scheme_end : "2025-03-09"
/// total_amount : 1000
/// paid_amount : 1000
/// pay_mode : "Cash"
/// ref_no : 123456790
/// pay_date : "2024-04-12"
/// pay_time : 1
/// status : 0
/// created_at : "2024-04-13T00:00:00.000000Z"
/// updated_at : "2024-04-13T00:00:00.000000Z"
/// gram : "0.20"
/// company_id : 2
/// rate : 5000
/// scheme_amount : 500
/// cus_id : 2
/// api_status : 1
/// scheme_id : 2

class GetCustomizedReportResponse {
  GetCustomizedReportResponse({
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

  GetCustomizedReportResponse.fromJson(dynamic json) {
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
GetCustomizedReportResponse copyWith({  num? id,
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
}) => GetCustomizedReportResponse(  id: id ?? this.id,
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