import 'dart:developer';

import 'package:c007_page_view_sync_list_view/helpers/colored_box_item.dart';
import 'package:c007_page_view_sync_list_view/helpers/rainbow_colors.dart';
import 'package:flutter/material.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

class ListViewScreen extends StatefulWidget {
  const ListViewScreen({
    super.key,
    required this.allColors,
  });
  final List<ColorInfo> allColors;

  @override
  State<ListViewScreen> createState() => _ListViewScreenState();
}

class _ListViewScreenState extends State<ListViewScreen> {
  final _scrollController = AutoScrollController(
    suggestedRowHeight: 80, // approximate height of each list item
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        controller: _scrollController,
        itemCount: widget.allColors.length,
        itemBuilder: (_, index) {
          final colorInfo = widget.allColors[index];
          return AutoScrollTag(
            key: ValueKey(index),
            controller: _scrollController,
            index: index,
            child: GestureDetector(
              // TODO: Implement
              onTap: () => log('Implement me $index'),
              child: ColoredBoxItem(
                colorInfo: colorInfo,
                isSelected: false,
              ),
            ),
          );
        },
      ),
    );
  }
}
