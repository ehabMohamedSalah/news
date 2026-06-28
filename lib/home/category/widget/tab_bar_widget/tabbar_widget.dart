import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news/model/SourceResponse.dart';
import 'package:news/utils/app_styles.dart';

class TabbarWidget extends StatelessWidget {
  final Source source;
  final bool isSelected;

  const TabbarWidget({
    super.key,
    required this.source,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            source.name ?? "",
            style: isSelected
                ? AppStyles.blackBold16
                : AppStyles.blackMedium14,
          ),
          const SizedBox(height: 4),
          if (isSelected)
            Container(
              width: 70,
              height: 2,
              color: Colors.black,
            ),
        ],
      ),
    );
  }
}