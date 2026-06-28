import 'package:flutter/material.dart';
import 'package:news/home/widget/category_card.dart';
import 'package:news/model/category_model.dart';

import 'package:news/utils/app_styles.dart';

import 'category/category_details.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<CategoryModel> categories=CategoryModel.getCategories();
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: Drawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Home"),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){}, icon: const Icon(Icons.search,color: Colors.black,)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 15,),
            Text("Good Morning\nHere is Some News For You",style: AppStyles.blackMedium24,),
            Expanded(
              child: ListView.separated(
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        print(categories[index].id);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CategoryDetails(
                              category: categories[index].id,
                            ),
                          ),
                        );                 },
                      child: CategoryCard(
                        category: categories[index],
                        index: index,
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(height:16 ,),
                  itemCount: categories.length,
              ),
            ),
          ],
        ),
      ),

    );
  }
}
