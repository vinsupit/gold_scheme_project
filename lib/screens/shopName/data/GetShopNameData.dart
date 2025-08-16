/// item : {"id":1,"company_name":"nithya","address":"Address","city":"34","state":"TN","pincode":123456,"des":"test","created_at":"2024-04-09T11:51:45.000000Z","updated_at":"2024-04-09T11:51:45.000000Z","status":0,"logo_path":null}
/// image_url : null

class GetShopName {
  GetShopName({
    this.item,
    this.imageUrl,});

  GetShopName.fromJson(dynamic json) {
    item = json['item'] != null ? Item.fromJson(json['item']) : null;
    imageUrl = json['image_url'];
  }
  Item? item;
  dynamic imageUrl;
  GetShopName copyWith({  Item? item,
    dynamic imageUrl,
  }) => GetShopName(  item: item ?? this.item,
    imageUrl: imageUrl ?? this.imageUrl,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (item != null) {
      map['item'] = item?.toJson();
    }
    map['image_url'] = imageUrl;
    return map;
  }

}

/// id : 1
/// company_name : "nithya"
/// address : "Address"
/// city : "34"
/// state : "TN"
/// pincode : 123456
/// des : "test"
/// created_at : "2024-04-09T11:51:45.000000Z"
/// updated_at : "2024-04-09T11:51:45.000000Z"
/// status : 0
/// logo_path : null

class Item {
  Item({
    this.id,
    this.companyName,
    this.address,
    this.city,
    this.state,
    this.pincode,
    this.des,
    this.createdAt,
    this.updatedAt,
    this.status,
    this.logoPath,});

  Item.fromJson(dynamic json) {
    id = json['id'];
    companyName = json['company_name'];
    address = json['address'];
    city = json['city'];
    state = json['state'];
    pincode = json['pincode'];
    des = json['des'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    status = json['status'];
    logoPath = json['logo_path'];
  }
  num? id;
  String? companyName;
  String? address;
  String? city;
  String? state;
  num? pincode;
  String? des;
  String? createdAt;
  String? updatedAt;
  num? status;
  dynamic logoPath;
  Item copyWith({  num? id,
    String? companyName,
    String? address,
    String? city,
    String? state,
    num? pincode,
    String? des,
    String? createdAt,
    String? updatedAt,
    num? status,
    dynamic logoPath,
  }) => Item(  id: id ?? this.id,
    companyName: companyName ?? this.companyName,
    address: address ?? this.address,
    city: city ?? this.city,
    state: state ?? this.state,
    pincode: pincode ?? this.pincode,
    des: des ?? this.des,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    status: status ?? this.status,
    logoPath: logoPath ?? this.logoPath,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['company_name'] = companyName;
    map['address'] = address;
    map['city'] = city;
    map['state'] = state;
    map['pincode'] = pincode;
    map['des'] = des;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['status'] = status;
    map['logo_path'] = logoPath;
    return map;
  }

}