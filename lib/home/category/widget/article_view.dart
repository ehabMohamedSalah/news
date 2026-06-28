import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:news/model/ArticleResponse.dart';
import 'package:news/utils/app_styles.dart';

class ArticleView extends StatelessWidget {

  Articles article;
  ArticleView({required this.article});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      width: double.infinity,
decoration: BoxDecoration(
  borderRadius: BorderRadius.circular(16),
  border: Border.all(
    color: Colors.grey
  )
),
      child: Column(
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(16),

              child: Image.network(article.urlToImage??"",height: 220,)),
          Text(article.description ?? "",style: AppStyles.blackBold16,maxLines: 2,overflow:TextOverflow.ellipsis ,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text("By ${article.author}",overflow:TextOverflow.ellipsis )),
              Text( "${article.publishedAt}",overflow:TextOverflow.ellipsis , ),
            ],
          )
        ],
      ),
      );
  }
}
