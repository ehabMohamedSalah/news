class CategoryModel {
  String name;
  String id;
  String image;
  CategoryModel({required this.name,required this.id,required this.image});


  //business entertainment general health science sports technology
  static List<CategoryModel> getCategories() {
    return [
      CategoryModel(
        name: "General",
        id: "general",
        image: "assets/images/general.png",
      ),

      CategoryModel(
        name: "Business",
        id: "business",
        image: "assets/images/busniess.png",
      ),
      CategoryModel(
        name: "Sports",
        id: "sports",
        image: "assets/images/sport.png",
      ),
      CategoryModel(
        name: "Technology",
        id: "technology",
        image: "assets/images/technology.png",
      ),

      CategoryModel(
        name: "Entertainment",
        id: "entertainment",
        image: "assets/images/entertainment.png",
      ),
      CategoryModel(
        name: "Health",
        id: "health",
        image: "assets/images/helth.png",
      ),
      CategoryModel(
        name: "Science",
        id: "science",
        image: "assets/images/science.png",
      ),
    ];
  }

}

