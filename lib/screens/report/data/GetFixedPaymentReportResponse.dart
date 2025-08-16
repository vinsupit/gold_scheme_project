/// id : 1
/// customer_id : "rejina-5"
/// cus_name : "kousik"
/// mobile : 9629390529
/// scheme_name : "demo"
/// scheme_amount : 6000
/// duriation_month : 5
/// payment_mode : "Cash"
/// ref_no : 1234
/// paid_date : "2024-04-09"
/// paid_time : 1
/// status : 0
/// created_at : "2024-04-10T07:31:48.000000Z"
/// updated_at : "2024-04-10T07:31:48.000000Z"
/// gram : "0.92"
/// company_id : 2
/// rate : 6500
/// paid_amount : 6000
/// fixed_installment : 0
/// cus_id : 7
/// api_status : 1
/// scheme_id : 2

class GetFixedReportResponse {
  GetFixedReportResponse({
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

  GetFixedReportResponse.fromJson(dynamic json) {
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
GetFixedReportResponse copyWith({  num? id,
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
}) => GetFixedReportResponse(  id: id ?? this.id,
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