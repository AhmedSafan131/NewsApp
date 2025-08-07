import 'package:flutter/material.dart';
import 'package:news_app/api/api_manger.dart';
import 'package:news_app/model/source_response.dart';
import 'package:news_app/ui/home/category_details/Source/source_tab_widget.dart';
import 'package:news_app/utils/app_colors.dart';

class CategoryDetails extends StatefulWidget {
  const CategoryDetails({super.key});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourceResponse?>(
      future: ApiManger.getSources(),
      builder: (context, snapshot) {
        //todo: loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greyColor,
            ), // CircularProgressIndicator
          ); // Center
        }
        //todo: server => response => success , error
        //todo: server => error
        if (snapshot.data?.status != 'ok') {
          return Column(
            children: [
              Text(
                'Something went wrong.',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {});
                },
                child: Text(
                  'Try Again',
                  style: Theme.of(context).textTheme.labelMedium,
                ), // ElevatedButton
              ), // Column
            ],
          );
        }
        //todo: error => client
        else if (snapshot.hasError) {
          return Column(
            children: [
              Text(
                'Something went wrong.',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.greyColor,
                ),
                onPressed: () {
                  ApiManger.getSources();

                  setState(() {});
                },
                child: Text(
                  'Try Again',
                  style: Theme.of(context).textTheme.labelMedium,
                ), // ElevatedButton
              ), // Column
            ],
          );
        }
        //todo: server => success
        var sourcesList = snapshot.data?.sources ?? [];
        return SourceTabWidget(sourcesList: sourcesList);
      },
    ); // FutureBuilder
  }
}
