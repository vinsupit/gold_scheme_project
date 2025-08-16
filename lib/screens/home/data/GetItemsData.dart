class GetItemsData {
  Item? item;
  String? imageUrl;
  String? imageData;
  String? decryptedImageData;

  GetItemsData(
      {this.item, this.imageUrl, this.imageData, this.decryptedImageData});

  GetItemsData.fromJson(Map<String, dynamic> json) {
    item = json['item'] != null ? new Item.fromJson(json['item']) : null;
    imageUrl = json['image_url'];
    imageData = json['image_data'];
    decryptedImageData = json['decrypted_image_data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.item != null) {
      data['item'] = this.item!.toJson();
    }
    data['image_url'] = this.imageUrl;
    data['image_data'] = this.imageData;
    data['decrypted_image_data'] = this.decryptedImageData;
    return data;
  }
}

class Item {
  int? id;
  String? categoryName;
  String? itemName;
  String? image;
  int? price;
  String? des;
  int? companyId;
  String? createdAt;
  String? updatedAt;

  Item(
      {this.id,
        this.categoryName,
        this.itemName,
        this.image,
        this.price,
        this.des,
        this.companyId,
        this.createdAt,
        this.updatedAt});

  Item.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    categoryName = json['category_name'];
    itemName = json['item_name'];
    image = json['image'];
    price = json['price'];
    des = json['des'];
    companyId = json['company_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['category_name'] = this.categoryName;
    data['item_name'] = this.itemName;
    data['image'] = this.image;
    data['price'] = this.price;
    data['des'] = this.des;
    data['company_id'] = this.companyId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}