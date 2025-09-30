import 'package:c007_page_view_sync_list_view/helpers/colored_box_item.dart';
import 'package:c007_page_view_sync_list_view/helpers/rainbow_colors.dart';
import 'package:flutter/material.dart';

import 'main.dart';

class PageViewScreen extends StatefulWidget {
  const PageViewScreen({
    super.key,
    required this.allColors,
  });
  final List<ColorInfo> allColors;

  @override
  State<PageViewScreen> createState() => _PageViewScreenState();
}

class _PageViewScreenState extends State<PageViewScreen> {
  final _pageController = PageController();

  void _onPageChanged() {
    if (_pageController.page! == _pageController.page!.floor()) {
      _pageController.jumpToPage(widget.allColors.indexOf(color.value));
    }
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
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) => color.value = widget.allColors[index],
        children: widget.allColors
            .map((color) => ColoredBoxItem(colorInfo: color))
            .toList(),
      ),
    );
  }
}
