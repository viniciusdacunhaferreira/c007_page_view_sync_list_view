import 'package:c007_page_view_sync_list_view/helpers/colored_box_item.dart';
import 'package:c007_page_view_sync_list_view/helpers/rainbow_colors.dart';
import 'package:c007_page_view_sync_list_view/main.dart';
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

  void _onPageChanged() async {
    await _scrollController.scrollToIndex(
      widget.allColors.indexOf(color.value),
      preferPosition: AutoScrollPosition.middle,
    );
  }

  @override
  void initState() {
    super.initState();

    color.addListener(_onPageChanged);
  }

  @override
  void dispose() {
    color.removeListener(_onPageChanged);

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder(
          valueListenable: color,
          builder: (context, value, child) {
            return ListView.builder(
              controller: _scrollController,
              itemCount: widget.allColors.length,
              itemBuilder: (_, index) {
                final colorInfo = widget.allColors[index];
                return AutoScrollTag(
                  key: ValueKey(index),
                  controller: _scrollController,
                  index: index,
                  child: GestureDetector(
                    onTap: () => color.value = colorInfo,
                    child: ColoredBoxItem(
                      colorInfo: colorInfo,
                      isSelected: color.value == colorInfo,
                    ),
                  ),
                );
              },
            );
          }),
    );
  }
}
