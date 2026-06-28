import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/home/category/widget/article_view.dart';
import 'package:news/home/category/widget/tab_bar_widget/tabbar_widget.dart';
import 'package:news/model/ArticleResponse.dart';
import 'package:news/model/SourceResponse.dart';

import '../../model/category_model.dart';

class CategoryDetails extends StatefulWidget {
  final String category;

  const CategoryDetails({
    super.key,
    required this.category,
  });

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  int selectedIndex = 0;
  String sourceId = "";

  late Future<SourceResponse> sourcesFuture;
  Future<ArticleResponse>? newsFuture;

  @override
  void initState() {
    super.initState();

    sourcesFuture = ApiManager.getSources(widget.category);

    sourcesFuture.then((value) {
      if (value.sources != null && value.sources!.isNotEmpty) {
        sourceId = value.sources!.first.id!;
        newsFuture = ApiManager.getNewsBySourceId(sourceId);
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(widget.category),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        actions: const [
          Icon(Icons.search),
        ],
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          FutureBuilder<SourceResponse>(
            future: sourcesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.grey),
                );
              }

              if (snapshot.hasError) {
                return Column(
                  children: [
                    const Text("Something went wrong"),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          sourcesFuture =
                              ApiManager.getSources(widget.category);
                        });
                      },
                      child: const Text("Retry"),
                    ),
                  ],
                );
              }

              if (snapshot.data?.status != "ok") {
                return Column(
                  children: [
                    Text(snapshot.data?.message ?? "Something went wrong"),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          sourcesFuture =
                              ApiManager.getSources(widget.category);
                        });
                      },
                      child: const Text("Retry"),
                    ),
                  ],
                );
              }

              var sourcesList = snapshot.data?.sources ?? [];

              if (sourcesList.isNotEmpty && sourceId.isEmpty) {
                sourceId = sourcesList.first.id!;
                newsFuture = ApiManager.getNewsBySourceId(sourceId);
              }

              return SizedBox(
                height: 50,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: sourcesList.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                          sourceId = sourcesList[index].id!;
                          newsFuture =
                              ApiManager.getNewsBySourceId(sourceId);
                        });
                      },
                      child: TabbarWidget(
                        source: sourcesList[index],
                        isSelected: selectedIndex == index,
                      ),
                    );
                  },
                ),
              );
            },
          ),
          Expanded(
            child: newsFuture == null
                ? const Center(
              child: CircularProgressIndicator(),
            )
                : FutureBuilder<ArticleResponse>(
              future: newsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: Colors.grey,
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text("Something went wrong"),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              newsFuture =
                                  ApiManager.getNewsBySourceId(sourceId);
                            });
                          },
                          child: const Text("Retry"),
                        ),
                      ],
                    ),
                  );
                }

                if (snapshot.data?.status != "ok") {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(snapshot.data?.message ??
                            "Something went wrong"),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              newsFuture =
                                  ApiManager.getNewsBySourceId(sourceId);
                            });
                          },
                          child: const Text("Retry"),
                        ),
                      ],
                    ),
                  );
                }

                var articleList = snapshot.data?.articles ?? [];

                return ListView.separated(
                  itemCount: articleList.length,
                  separatorBuilder: (_, __) =>
                  const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 16),
                      child: ArticleView(
                        article: articleList[index],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}