class GetInstallmentPay {
  Customer? customer;
  int? totalPaymonth;
  int? totalSchemeDuration;
  int? balanceAmount;

  GetInstallmentPay(
      {this.customer,
        this.totalPaymonth,
        this.totalSchemeDuration,
        this.balanceAmount});

  GetInstallmentPay.fromJson(Map<String, dynamic> json) {
    customer = json['customer'] != null
        ? new Customer.fromJson(json['customer'])
        : null;
    totalPaymonth = json['total_paymonth'];
    totalSchemeDuration = json['total_scheme_duration'];
    balanceAmount = json['balance_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.customer != null) {
      data['customer'] = this.customer!.toJson();
    }
    data['total_paymonth'] = this.totalPaymonth;
    data['total_scheme_duration'] = this.totalSchemeDuration;
    data['balance_amount'] = this.balanceAmount;
    return data;
  }
}

class Customer {
  int? id;
  int? schemeId;
  int? schemeType;
  int? schemeAmount;
  String? customerName;
  int? phone;
  String? address;
  String? city;
  String? state;
  int? pincode;
  String? nomineName;
  String? idProof;
  int? idProofNo;
  String? schemeDate;
  Null? endDate;
  int? status;
  int? companyId;
  String? createdAt;
  String? updatedAt;
  String? customerCode;
  Null? closingDate;
  Null? finalAmount;
  int? apiStatus;
  int? pinNumber;

  Customer(
      {this.id,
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
        this.pinNumber});

  Customer.fromJson(Map<String, dynamic> json) {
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['scheme_id'] = this.schemeId;
    data['scheme_type'] = this.schemeType;
    data['scheme_amount'] = this.schemeAmount;
    data['customer_name'] = this.customerName;
    data['phone'] = this.phone;
    data['address'] = this.address;
    data['city'] = this.city;
    data['state'] = this.state;
    data['pincode'] = this.pincode;
    data['nomine_name'] = this.nomineName;
    data['id_proof'] = this.idProof;
    data['id_proof_no'] = this.idProofNo;
    data['scheme_date'] = this.schemeDate;
    data['end_date'] = this.endDate;
    data['status'] = this.status;
    data['company_id'] = this.companyId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['customer_code'] = this.customerCode;
    data['closing_date'] = this.closingDate;
    data['final_amount'] = this.finalAmount;
    data['api_status'] = this.apiStatus;
    data['pin_number'] = this.pinNumber;
    return data;
  }
}