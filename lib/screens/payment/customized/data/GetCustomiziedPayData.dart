/// customer : {"id":79,"scheme_id":2,"scheme_type":2,"scheme_amount":500,"customer_name":"dibwsk","phone":9894738676,"address":"subdj","city":"gsisbdj","state":"bsisbidjd","pincode":5731853,"nomine_name":"subejd","id_proof":"Aadhaar card","id_proof_no":843814,"scheme_date":"2024-04-19","end_date":"2025-03-19","status":0,"company_id":2,"created_at":"2024-04-18T07:39:44.000000Z","updated_at":"2024-04-18T07:39:44.000000Z","customer_code":"rejina-76","closing_date":null,"final_amount":null,"api_status":1,"pin_number":111111}
/// received_amount : 1000

class GetCustomizedPayResponseData {
  GetCustomizedPayResponseData({
    this.customer,
    this.receivedAmount,});

  GetCustomizedPayResponseData.fromJson(dynamic json) {
    customer = json['customer'] != null ? Customer.fromJson(json['customer']) : null;
    receivedAmount = json['received_amount'];
  }
  Customer? customer;
  num? receivedAmount;
  GetCustomizedPayResponseData copyWith({  Customer? customer,
    num? receivedAmount,
  }) => GetCustomizedPayResponseData(  customer: customer ?? this.customer,
    receivedAmount: receivedAmount ?? this.receivedAmount,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (customer != null) {
      map['customer'] = customer?.toJson();
    }
    map['received_amount'] = receivedAmount;
    return map;
  }

}

/// id : 79
/// scheme_id : 2
/// scheme_type : 2
/// scheme_amount : 500
/// customer_name : "dibwsk"
/// phone : 9894738676
/// address : "subdj"
/// city : "gsisbdj"
/// state : "bsisbidjd"
/// pincode : 5731853
/// nomine_name : "subejd"
/// id_proof : "Aadhaar card"
/// id_proof_no : 843814
/// scheme_date : "2024-04-19"
/// end_date : "2025-03-19"
/// status : 0
/// company_id : 2
/// created_at : "2024-04-18T07:39:44.000000Z"
/// updated_at : "2024-04-18T07:39:44.000000Z"
/// customer_code : "rejina-76"
/// closing_date : null
/// final_amount : null
/// api_status : 1
/// pin_number : 111111

class Customer {
  Customer({
    this.id,
    this.schemeId,
    this.schemeType,
    this.schemeAmount,
    this.customerName,
    this.phone,
    this.address,
    this.city,
    this.state,
    this.pincode,
    this.nomineName,
    this.idProof,
    this.idProofNo,
    this.schemeDate,
    this.endDate,
    this.status,
    this.companyId,
    this.createdAt,
    this.updatedAt,
    this.customerCode,
    this.closingDate,
    this.finalAmount,
    this.apiStatus,
    this.pinNumber,});

  Customer.fromJson(dynamic json) {
    id = json['id'];
    schemeId = json['scheme_id'];
    schemeType = json['scheme_type'];
    schemeAmount = json['scheme_amount'];
    customerName = json['customer_name'];
    phone = json['phone'];
    address = json['address'];
    city = json['city'];
    state = json['state'];
    pincode = json['pincode'];
    nomineName = json['nomine_name'];
    idProof = json['id_proof'];
    idProofNo = json['id_proof_no'];
    schemeDate = json['scheme_date'];
    endDate = json['end_date'];
    status = json['status'];
    companyId = json['company_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    customerCode = json['customer_code'];
    closingDate = json['closing_date'];
    finalAmount = json['final_amount'];
    apiStatus = json['api_status'];
    pinNumber = json['pin_number'];
  }
  num? id;
  num? schemeId;
  num? schemeType;
  num? schemeAmount;
  String? customerName;
  num? phone;
  String? address;
  String? city;
  String? state;
  num? pincode;
  String? nomineName;
  String? idProof;
  num? idProofNo;
  String? schemeDate;
  String? endDate;
  num? status;
  num? companyId;
  String? createdAt;
  String? updatedAt;
  String? customerCode;
  dynamic closingDate;
  dynamic finalAmount;
  num? apiStatus;
  num? pinNumber;
  Customer copyWith({  num? id,
    num? schemeId,
    num? schemeType,
    num? schemeAmount,
    String? customerName,
    num? phone,
    String? address,
    String? city,
    String? state,
    num? pincode,
    String? nomineName,
    String? idProof,
    num? idProofNo,
    String? schemeDate,
    String? endDate,
    num? status,
    num? companyId,
    String? createdAt,
    String? updatedAt,
    String? customerCode,
    dynamic closingDate,
    dynamic finalAmount,
    num? apiStatus,
    num? pinNumber,
  }) => Customer(  id: id ?? this.id,
    schemeId: schemeId ?? this.schemeId,
    schemeType: schemeType ?? this.schemeType,
    schemeAmount: schemeAmount ?? this.schemeAmount,
    customerName: customerName ?? this.customerName,
    phone: phone ?? this.phone,
    address: address ?? this.address,
    city: city ?? this.city,
    state: state ?? this.state,
    pincode: pincode ?? this.pincode,
    nomineName: nomineName ?? this.nomineName,
    idProof: idProof ?? this.idProof,
    idProofNo: idProofNo ?? this.idProofNo,
    schemeDate: schemeDate ?? this.schemeDate,
    endDate: endDate ?? this.endDate,
    status: status ?? this.status,
    companyId: companyId ?? this.companyId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    customerCode: customerCode ?? this.customerCode,
    closingDate: closingDate ?? this.closingDate,
    finalAmount: finalAmount ?? this.finalAmount,
    apiStatus: apiStatus ?? this.apiStatus,
    pinNumber: pinNumber ?? this.pinNumber,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['scheme_id'] = schemeId;
    map['scheme_type'] = schemeType;
    map['scheme_amount'] = schemeAmount;
    map['customer_name'] = customerName;
    map['phone'] = phone;
    map['address'] = address;
    map['city'] = city;
    map['state'] = state;
    map['pincode'] = pincode;
    map['nomine_name'] = nomineName;
    map['id_proof'] = idProof;
    map['id_proof_no'] = idProofNo;
    map['scheme_date'] = schemeDate;
    map['end_date'] = endDate;
    map['status'] = status;
    map['company_id'] = companyId;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['customer_code'] = customerCode;
    map['closing_date'] = closingDate;
    map['final_amount'] = finalAmount;
    map['api_status'] = apiStatus;
    map['pin_number'] = pinNumber;
    return map;
  }

}
