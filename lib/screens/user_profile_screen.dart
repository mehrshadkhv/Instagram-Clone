import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:instagram/constants/constants.dart';
import 'package:material_ui/material_ui.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBackgroundColor,
      body: DefaultTabController(
        length: 2,
        child: NestedScrollView(
          headerSliverBuilder: (context, isScrolled) {
            return [
              SliverAppBar(
                //pinned: true,
                toolbarHeight: 80,
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(top: 18, right: 18),
                    child: Icon(Icons.menu, color: whiteColor),
                  ),
                ],
                bottom: PreferredSize(
                  preferredSize: Size.fromHeight(10),
                  child: Container(
                    height: 14,
                    decoration: BoxDecoration(
                      color: darkBackgroundColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                      ),
                    ),
                  ),
                ),
                backgroundColor: pinkColor,
                expandedHeight: 173,
                flexibleSpace: FlexibleSpaceBar(
                  background: Image.asset(
                    'assets/images/profile_appbar.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SliverToBoxAdapter(child: _getHeaderProfile()),
              SliverPersistentHeader(
                pinned: true,
                floating: true,
                delegate: TabBarViewDelegate(
                  tabBar: TabBar(
                    dividerColor: Colors.transparent,
                    indicatorColor: pinkColor,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicatorWeight: 2,
                    tabs: [
                      Tab(
                        child: Image.asset('assets/images/icon_tab_posts.png'),
                      ),
                      Tab(
                        child: Image.asset(
                          'assets/images/icon_tab_bookmark.png',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(children: [_getTabBarView(), _getTabBarView()]),
        ),
      ),
    );
  }

  Widget _getTabBarView() {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.only(left: 8.0, right: 8.0, top: 20.0),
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
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,

              repeatPattern: QuiltedGridRepeatPattern.inverted,

              pattern: [
                QuiltedGridTile(1, 1),
                QuiltedGridTile(2, 2),

                QuiltedGridTile(1, 1),
                QuiltedGridTile(1, 1),
                QuiltedGridTile(1, 1),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _getHeaderProfile() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  border: Border.all(color: pinkColor, width: 2),
                  borderRadius: BorderRadius.all(Radius.circular(17)),
                ),
                child: Padding(
                  padding: EdgeInsets.all(2),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(13)),
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: Image.asset('assets/images/profile.png'),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 15),
              SizedBox(
                height: 70,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'امیراحمد برنامه‌نویس موبایل',
                        style: TextStyle(
                          fontFamily: 'SM',
                          fontSize: 12,
                          color: whiteColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'amirahmadadibii',
                        style: TextStyle(
                          fontFamily: 'GB',
                          fontSize: 12,
                          color: lightGreyColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Spacer(),
              Image.asset('assets/images/icon_profile_edit.png'),
            ],
          ),
          SizedBox(height: 5),
          Text(
            'برنامه نویس فلاتر و اندروید، مدرس محبوب ترین\n'
            'دوره مکتب خونه و برنامه نویس سابق زرین پال\n'
            'تخصص برنامه‌نویسی یعنی آینده و تاثیرگذاری\n'
            'آموزش رایگان 👇',
            textAlign: TextAlign.left,
            style: TextStyle(fontFamily: 'SM', fontSize: 14, color: whiteColor),
          ),
          SizedBox(height: 5),
          Row(
            children: [
              Image.asset('assets/images/icon_link.png'),
              SizedBox(width: 5),
              Text(
                'yek.link/Amirahmad',
                style: TextStyle(fontSize: 14, color: Color(0XFF55B9F7)),
              ),
            ],
          ),
          SizedBox(height: 5),
          Row(
            children: [
              Image.asset('assets/images/icon_job.png'),
              SizedBox(width: 5),
              Text(
                'Developer',
                style: TextStyle(fontSize: 14, color: lightGreyColor),
              ),
              SizedBox(width: 10),
              Image.asset('assets/images/icon_location.png'),
              SizedBox(width: 5),
              Text(
                'Iran',
                style: TextStyle(fontSize: 14, color: lightGreyColor),
              ),
            ],
          ),
          SizedBox(height: 5),
          Row(
            children: [
              Text(
                '23',
                style: TextStyle(
                  fontSize: 14,
                  color: whiteColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 5),
              Text(
                'Posts',
                style: TextStyle(fontSize: 14, color: lightGreyColor),
              ),
              SizedBox(width: 10),
              Text(
                '16.2K',
                style: TextStyle(
                  fontSize: 14,
                  color: whiteColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 5),
              Text(
                'Followers',
                style: TextStyle(fontSize: 14, color: lightGreyColor),
              ),
              SizedBox(width: 10),
              Text(
                '280',
                style: TextStyle(
                  fontSize: 14,
                  color: whiteColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 5),
              Text(
                'Following',
                style: TextStyle(fontSize: 14, color: lightGreyColor),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: pinkColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  foregroundColor: whiteColor,
                  minimumSize: const Size(187, 46),
                  textStyle: TextStyle(fontFamily: 'GB', fontSize: 16),
                ),
                onPressed: () {},
                child: Text('Follow'),
              ),
              SizedBox(width: 15),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  side: BorderSide(color: lightGreyColor, width: 2),
                  foregroundColor: lightGreyColor,
                  minimumSize: const Size(187, 46),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                ),
                child: Text(
                  'Message',
                  style: TextStyle(fontFamily: 'GB', fontSize: 12.0),
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          _getStoryList(),
        ],
      ),
    );
  }
}

Widget _getStoryList() {
  return SizedBox(
    height: 120,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 10,
      itemBuilder: (context, index) {
        return index == 0 ? _getAddStoryBox() : _getStoryListBox();
      },
    ),
  );
}

Widget _getStoryListBox() {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
    child: Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          child: SizedBox(
            height: 58,
            width: 58,
            child: Image.asset('assets/images/story_photo.png'),
          ),
        ),
        SizedBox(height: 10),
        Text('Flutter VIP', style: TextStyle(fontSize: 10, color: whiteColor)),
      ],
    ),
  );
}

Widget _getAddStoryBox() {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
    child: Column(
      children: [
        Container(
          height: 64,
          width: 64,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(17),
          ),
          child: Padding(
            padding: const EdgeInsets.all(2.0),
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: darkBackgroundColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Image.asset('assets/images/icon_plus.png'),
            ),
          ),
        ),
        SizedBox(height: 10),
        Text('New', style: TextStyle(fontSize: 10, color: whiteColor)),
      ],
    ),
  );
}

class TabBarViewDelegate extends SliverPersistentHeaderDelegate {
  TabBarViewDelegate({required this._tabBar});
  final TabBar _tabBar;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: darkBackgroundColor, child: _tabBar);
  }

  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  double get minExtent => _tabBar.preferredSize.height;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
