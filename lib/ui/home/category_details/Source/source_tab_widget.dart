import 'package:flutter/material.dart';
import 'package:news_app/api/api_manger.dart';
import 'package:news_app/model/NewsResponse.dart';
import 'package:news_app/model/source_response.dart';
import 'package:news_app/ui/home/category_details/Source/source_name.dart';
import 'package:news_app/ui/home/category_details/news/news_widget.dart';
import 'package:news_app/utils/app_colors.dart';

class SourceTabWidget extends StatefulWidget {
  final List<Source> sourcesList;

  SourceTabWidget({super.key, required List<Source> sourcesList})
    : sourcesList = sourcesList.where((s) => s.id?.isNotEmpty == true).toList();

  @override
  State<SourceTabWidget> createState() => _SourceTabWidgetState();
}

class _SourceTabWidgetState extends State<SourceTabWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.sourcesList.length,
      child: Column(
        children: [
          TabBar(
            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            isScrollable: true,
            dividerColor: AppColors.transparentColor,
            tabAlignment: TabAlignment.start,
            tabs: widget.sourcesList.map((source) {
              return SourceName(
                source: source,
                isSelected: selectedIndex == widget.sourcesList.indexOf(source),
              );
            }).toList(),
          ),
          Expanded(
            child: FutureBuilder<NewsResponse?>(
              future: ApiManger.getNewsBySourceId(
                widget.sourcesList[selectedIndex].id,
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.greyColor,
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Something went wrong.',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {});
                          },
                          child: const Text('Try Again'),
                        ),
                      ],
                    ),
                  );
                }

                if (snapshot.data?.status != 'ok') {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'No news available.',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {});
                          },
                          child: const Text('Try Again'),
                        ),
                      ],
                    ),
                  );
                }

                final newsList = snapshot.data?.articles ?? [];
                if (newsList.isEmpty) {
                  return const Center(child: Text('No news articles found.'));
                }

                return NewsWidget(newsList: newsList);
              },
            ),
          ),
        ],
      ),
    );
  }
}
