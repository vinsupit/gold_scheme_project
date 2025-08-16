/// rate : 4000
/// period : "1"
/// date : "2024-04-27"
/// time : "10:22:00"
/// status : 0
/// company_id : 2
/// created_at : "2024-04-27T04:52:33.000000Z"
/// updated_at : "2024-04-27T04:52:33.000000Z"
/// id : 10
/// silver_rate : 3500

class GetgoldRate {
  GetgoldRate({
    this.rate,
    this.period,
    this.date,
    this.time,
    this.status,
    this.companyId,
    this.createdAt,
    this.updatedAt,
    this.id,
    this.silverRate,});

  GetgoldRate.fromJson(dynamic json) {
    rate = json['rate'];
    period = json['period'];
    date = json['date'];
    time = json['time'];
    status = json['status'];
    companyId = json['company_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    id = json['id'];
    silverRate = json['silver_rate'];
  }
  num? rate;
  String? period;
  String? date;
  String? time;
  num? status;
  num? companyId;
  String? createdAt;
  String? updatedAt;
  num? id;
  num? silverRate;
  GetgoldRate copyWith({  num? rate,
    String? period,
    String? date,
    String? time,
    num? status,
    num? companyId,
    String? createdAt,
    String? updatedAt,
    num? id,
    num? silverRate,
  }) => GetgoldRate(  rate: rate ?? this.rate,
    period: period ?? this.period,
    date: date ?? this.date,
    time: time ?? this.time,
    status: status ?? this.status,
    companyId: companyId ?? this.companyId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    silverRate: silverRate ?? this.silverRate,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['rate'] = rate;
    map['period'] = period;
    map['date'] = date;
    map['time'] = time;
    map['status'] = status;
    map['company_id'] = companyId;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['id'] = id;
    map['silver_rate'] = silverRate;
    return map;
  }

}
