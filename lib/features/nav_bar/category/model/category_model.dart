
class CategoryModel{
int? id;
String? photo, name;
List<SubCategoryModel>? subCategories;

CategoryModel({this.id, this.photo, this.name, this.subCategories});
}

class SubCategoryModel{
  int? id;
  String? photo, name;

  SubCategoryModel ({this.id, this.photo, this.name});
}