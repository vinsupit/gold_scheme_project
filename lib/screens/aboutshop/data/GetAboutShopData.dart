/// item : {"id":6,"company_name":"test1","address":"East Street","city":"34","state":"cbe","pincode":234562,"des":"Description","created_at":"2024-04-16T13:18:39.000000Z","updated_at":"2024-04-16T13:18:39.000000Z","status":0,"logo_path":"661e7aaf7cdd4.png","email":"test.vinsup@gmail.com","phone_no":7395956587,"founder":"FounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounder","bis_hallmark":"BIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS Hallmark","quality":"Quality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality Assurancev","collections":"CollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollections","founder_image":"661e7aaf7d024.png"}
/// founder_image_url : "https://vinsupgold.vinsuppos.com/storage/founders/661e7aaf7d024.png"
/// company_logo_url : "https://vinsupgold.vinsuppos.com/storage/company_logo/661e7aaf7cdd4.png"

class GetAboutResponseData {
  GetAboutResponseData({
    this.item,
    this.founderImageUrl,
    this.companyLogoUrl,});

  GetAboutResponseData.fromJson(dynamic json) {
    item = json['item'] != null ? Item.fromJson(json['item']) : null;
    founderImageUrl = json['founder_image_url'];
    companyLogoUrl = json['company_logo_url'];
  }
  Item? item;
  String? founderImageUrl;
  String? companyLogoUrl;
  GetAboutResponseData copyWith({  Item? item,
    String? founderImageUrl,
    String? companyLogoUrl,
  }) => GetAboutResponseData(  item: item ?? this.item,
    founderImageUrl: founderImageUrl ?? this.founderImageUrl,
    companyLogoUrl: companyLogoUrl ?? this.companyLogoUrl,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (item != null) {
      map['item'] = item?.toJson();
    }
    map['founder_image_url'] = founderImageUrl;
    map['company_logo_url'] = companyLogoUrl;
    return map;
  }

}

/// id : 6
/// company_name : "test1"
/// address : "East Street"
/// city : "34"
/// state : "cbe"
/// pincode : 234562
/// des : "Description"
/// created_at : "2024-04-16T13:18:39.000000Z"
/// updated_at : "2024-04-16T13:18:39.000000Z"
/// status : 0
/// logo_path : "661e7aaf7cdd4.png"
/// email : "test.vinsup@gmail.com"
/// phone_no : 7395956587
/// founder : "FounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounderFounder"
/// bis_hallmark : "BIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS HallmarkBIS Hallmark"
/// quality : "Quality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality AssuranceQuality Assurancev"
/// collections : "CollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollectionsCollections"
/// founder_image : "661e7aaf7d024.png"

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
    this.logoPath,
    this.email,
    this.phoneNo,
    this.founder,
    this.bisHallmark,
    this.quality,
    this.collections,
    this.founderImage,});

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
    email = json['email'];
    phoneNo = json['phone_no'];
    founder = json['founder'];
    bisHallmark = json['bis_hallmark'];
    quality = json['quality'];
    collections = json['collections'];
    founderImage = json['founder_image'];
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
  String? logoPath;
  String? email;
  num? phoneNo;
  String? founder;
  String? bisHallmark;
  String? quality;
  String? collections;
  String? founderImage;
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
    String? logoPath,
    String? email,
    num? phoneNo,
    String? founder,
    String? bisHallmark,
    String? quality,
    String? collections,
    String? founderImage,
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
    email: email ?? this.email,
    phoneNo: phoneNo ?? this.phoneNo,
    founder: founder ?? this.founder,
    bisHallmark: bisHallmark ?? this.bisHallmark,
    quality: quality ?? this.quality,
    collections: collections ?? this.collections,
    founderImage: founderImage ?? this.founderImage,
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
    map['email'] = email;
    map['phone_no'] = phoneNo;
    map['founder'] = founder;
    map['bis_hallmark'] = bisHallmark;
    map['quality'] = quality;
    map['collections'] = collections;
    map['founder_image'] = founderImage;
    return map;
  }

}
