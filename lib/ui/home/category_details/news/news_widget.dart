import 'package:flutter/material.dart';
import 'package:news_app/api/api_manger.dart';
import 'package:news_app/model/NewsResponse.dart';
import 'package:news_app/model/source_response.dart';
import 'package:news_app/ui/home/category_details/news/news_item.dart';
import 'package:news_app/utils/app_colors.dart';

class NewsWiget extends StatelessWidget {
  final Source source;
  const NewsWiget({super.key, required this.source});

  @override
  Widget build(BuildContext context) {
    // تحقق آمن قبل استدعاء API
    final sourceId = source.id;
    if (sourceId == null || sourceId.isEmpty) {
      return Center(
        child: Text(
          'Invalid source ID.',
          style: Theme.of(context).textTheme.labelMedium,
        ),
      );
    }

    return FutureBuilder<NewsResponse?>(
      future: ApiManger.getNewsBySourceId(sourceId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Something went wrong.',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.greyColor,
                ),
                onPressed: () {
                  // إعادة البناء تلقائيًا عند تغيير future (أو استخدم StatefulWidget)
                },
                child: Text(
                  'Try Again',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
            ],
          );
        }

        final news = snapshot.data;
        if (news == null ||
            news.status != 'ok' ||
            news.articles == null ||
            news.articles!.isEmpty) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                news?.message ?? 'No news found.',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {},
                child: Text(
                  'Try Again',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
            ],
          );
        }
        var newsList = snapshot.data?.articles ?? [];
        return ListView.separated(
          itemBuilder: (context, index) {
            return NewsItem(news: newsList[index]);
          },
          separatorBuilder: (context, index) {
            return SizedBox(height: MediaQuery.of(context).size.height * 0.02);
          },
          itemCount: newsList.length,
        );
      },
    );

    // ✅ عرض الأخبار
    // return ListView.builder(
    //   itemCount: news.articles!.length,
    //   itemBuilder: (context, index) {
    //     final article = news.articles![index];
    //     return ListTile(
    //       title: Text(article.title ?? 'No Title'),
    //       subtitle: Text(article.description ?? 'No Description'),
    //     );
    //   },
    // );
  }
}
