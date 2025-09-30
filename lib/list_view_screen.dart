import 'package:c007_page_view_sync_list_view/helpers/colored_box_item.dart';
import 'package:c007_page_view_sync_list_view/helpers/rainbow_colors.dart';
import 'package:flutter/material.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

class ListViewScreen extends StatefulWidget {
  const ListViewScreen({
    super.key,
    required this.allColors,
    required this.currentColorIndex,
  });
  final List<ColorInfo> allColors;
  final ValueNotifier<int> currentColorIndex;

  @override
  State<ListViewScreen> createState() => _ListViewScreenState();
}

class _ListViewScreenState extends State<ListViewScreen> {
  final _scrollController = AutoScrollController(
    suggestedRowHeight: 80, // approximate height of each list item
  );

  void _onPageChanged() async {
    await _scrollController.scrollToIndex(
      widget.currentColorIndex.value,
      preferPosition: AutoScrollPosition.middle,
    );
  }

  @override
  void initState() {
    super.initState();

    widget.currentColorIndex.addListener(_onPageChanged);
  }

  @override
  void dispose() {
    widget.currentColorIndex.removeListener(_onPageChanged);

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        controller: _scrollController,
        itemCount: widget.allColors.length,
        itemBuilder: (_, index) {
          final colorInfo = widget.allColors[index];
          return ValueListenableBuilder(
            valueListenable: widget.currentColorIndex,
            builder: (context, value, _) {
              return AutoScrollTag(
                key: ValueKey(index),
                controller: _scrollController,
                index: index,
                child: GestureDetector(
                  onTap: () => widget.currentColorIndex.value = index,
                  child: ColoredBoxItem(
                    colorInfo: colorInfo,
                    isSelected: value == index,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
