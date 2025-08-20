import 'package:daily_digest/models/category_model.dart';

List<CategoryModel>getCategories(){
  List<CategoryModel>category=[];
  CategoryModel categoryModel=new CategoryModel();
  categoryModel.categoryName="Business";
  categoryModel.lottiePath="assets/business.json";
  category.add(categoryModel);

  categoryModel=new CategoryModel();
  categoryModel.categoryName="science";
  categoryModel.lottiePath="assets/science.json";
  category.add(categoryModel);

  categoryModel= new CategoryModel();
  categoryModel.categoryName="entertainment";
  categoryModel.lottiePath="assets/entertainment.json";
  category.add(categoryModel);

  categoryModel=new CategoryModel();
  categoryModel.categoryName="sports";
  categoryModel.lottiePath="assets/sports.json";
  category.add(categoryModel);

  categoryModel=new CategoryModel();
  categoryModel.categoryName="technology";
  categoryModel.lottiePath="assets/technology.json";
  category.add(categoryModel);

  return category;
}
