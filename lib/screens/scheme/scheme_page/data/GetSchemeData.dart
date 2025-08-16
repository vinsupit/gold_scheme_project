/// id : 2
/// plan : "demo"
/// plan_duration : 5
/// date : "2024-04-09"
/// status : 0
/// company_id : 2
/// created_at : "2024-04-09T11:54:54.000000Z"
/// updated_at : "2024-04-09T11:55:04.000000Z"
/// scheme_amount : 6000

class   GetSchemeData {
  GetSchemeData({
    this.id,
    this.plan,
    this.planDuration,
    this.date,
    this.status,
    this.companyId,
    this.createdAt,
    this.updatedAt,
    this.schemeAmount,});

  GetSchemeData.fromJson(dynamic json) {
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
  GetSchemeData copyWith({  num? id,
    String? plan,
    num? planDuration,
    String? date,
    num? status,
    num? companyId,
    String? createdAt,
    String? updatedAt,
    num? schemeAmount,
  }) => GetSchemeData(  id: id ?? this.id,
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