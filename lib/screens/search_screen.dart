import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:instagram/constants/constants.dart';
import 'package:material_ui/material_ui.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBackgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _getSearchBox()),
            SliverToBoxAdapter(child: _getStoryList()),

            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate((context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(10),

                    child: SizedBox.expand(
                      child: Image.asset(
                        'assets/images/item$index.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                }, childCount: 10),
                gridDelegate: SliverQuiltedGridDelegate(
                  crossAxisCount: 3,
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 4,

                  repeatPattern: QuiltedGridRepeatPattern.inverted,

                  pattern: [
                    // ردیف اول: یک تصویر عمودی و یک تصویر بزرگ
                    QuiltedGridTile(2, 1),
                    QuiltedGridTile(2, 2),

                    // ردیف دوم و سوم: تصاویر مربعی
                    QuiltedGridTile(1, 1),
                    QuiltedGridTile(1, 1),
                    QuiltedGridTile(1, 1),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getSearchBox() {
    return Container(
      height: 46.0,
      margin: EdgeInsets.only(left: 18.0, right: 18.0, top: 12.0),
      decoration: BoxDecoration(
        color: secondaryBackgroundColor,
        borderRadius: BorderRadius.all(Radius.circular(13.0)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Row(
          children: [
            Image.asset('assets/images/icon_search.png'),
            SizedBox(width: 15.0),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  hintText: 'Search...',
                  hintStyle: TextStyle(color: whiteColor),
                ),
              ),
            ),
            SizedBox(width: 15.0),
            Image.asset('assets/images/icon_scan.png'),
          ],
        ),
      ),
    );
  }

  Widget _getStoryList() {
    return Container(
      height: 23,
      margin: EdgeInsets.only(top: 20.0, bottom: 20.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(right: 16.0, left: 16.0),
            decoration: BoxDecoration(
              color: secondaryBackgroundColor,
              borderRadius: BorderRadius.all(Radius.circular(8.0)),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18.0,
                  vertical: 4.0,
                ),
                child: Text(
                  'Amirahmad',
                  style: TextStyle(
                    color: whiteColor,
                    fontSize: 12.0,
                    fontFamily: 'GM',
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
