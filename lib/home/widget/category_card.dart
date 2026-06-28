import 'package:flutter/material.dart';
import 'package:news/model/category_model.dart';
import 'package:news/utils/app_styles.dart';

class CategoryCard extends StatelessWidget {
  CategoryModel category;
  int index;
  CategoryCard({super.key,required this.category,required this.index});


  @override
  Widget build(BuildContext context) {
    return Container(
       child: Stack(
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(10),child: Image.asset(category.image,fit: BoxFit.fill,)),
          (index%2==0)?Positioned(
            bottom: 30,
            right: 30,
            child: Container(

              width: 169,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(84),
              ),
              child: Column(
                children: [
                  Text(category.name,style: AppStyles.whiteMedium24,),
              SizedBox(height: 10,),
                   Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(84)

                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("View All",style: AppStyles.blackMedium24,),
                          CircleAvatar(
                              backgroundColor: Colors.white,
                              radius: 16,
                               child: Icon(Icons.arrow_forward_ios,color: Colors.black,))
                        ],
                      ),
                    ),

                ],
              ),
            ),
          ):Positioned(
            bottom: 30,

            left: 30,
            child: Container(

              width: 169,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(84),
              ),
              child: Column(
                children: [
                  Text(category.name,style: AppStyles.whiteMedium24,),
                  SizedBox(height: 10,),
                  Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(84)

                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 16,
                            child: Icon(Icons.arrow_back_ios,color: Colors.black,)),
                        Text("View All",style: AppStyles.blackMedium24,),

                      ],
                    ),
                  ),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
