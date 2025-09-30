import 'package:c007_page_view_sync_list_view/helpers/colored_box_item.dart';
import 'package:c007_page_view_sync_list_view/helpers/rainbow_colors.dart';
import 'package:flutter/material.dart';

class PageViewScreen extends StatefulWidget {
  const PageViewScreen({
    super.key,
    required this.allColors,
    required this.currentColorIndex,
  });
  final List<ColorInfo> allColors;
  final ValueNotifier<int> currentColorIndex;

  @override
  State<PageViewScreen> createState() => _PageViewScreenState();
}

class _PageViewScreenState extends State<PageViewScreen> {
  final _pageController = PageController();

  void _onPageChanged() {
    if (_pageController.page! == _pageController.page!.floor()) {
      _pageController.jumpToPage(widget.currentColorIndex.value);
    }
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
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) => widget.currentColorIndex.value = index,
        children: widget.allColors
            .map((color) => ColoredBoxItem(colorInfo: color))
            .toList(),
      ),
    );
  }
}
