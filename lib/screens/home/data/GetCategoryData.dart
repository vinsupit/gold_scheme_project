class GetCategoryData {
  int? id;
  String? categoryName;
  String? des;
  int? companyId;
  String? createdAt;
  String? updatedAt;

  GetCategoryData(
      {this.id,
        this.categoryName,
        this.des,
        this.companyId,
        this.createdAt,
        this.updatedAt});

  GetCategoryData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    categoryName = json['category_name'];
    des = json['des'];
    companyId = json['company_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['category_name'] = this.categoryName;
    data['des'] = this.des;
    data['company_id'] = this.companyId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}