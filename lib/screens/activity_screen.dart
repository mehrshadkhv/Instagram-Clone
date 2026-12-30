import 'package:instagram/constants/constants.dart';
import 'package:instagram/model/enums/activity_type_enum.dart';
import 'package:material_ui/material_ui.dart';

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: darkBackgroundColor,
              height: 70,
              child: TabBar(
                controller: _tabController,
                unselectedLabelColor: whiteColor,
                labelColor: whiteColor,
                dividerColor: Colors.transparent,
                labelStyle: TextStyle(
                  fontSize: 20,
                  fontFamily: 'GB',
                  color: whiteColor,
                ),
                indicatorColor: pinkColor,
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorWeight: 2,
                indicatorPadding: EdgeInsets.symmetric(horizontal: 20.0),
                tabs: [
                  Tab(text: 'Following'),
                  Tab(text: 'You'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [_getSampleList(), _getSampleList()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getSampleList() {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(left: 30, top: 20),
            child: Text(
              'New',
              style: TextStyle(
                fontFamily: 'GB',
                fontSize: 16,
                color: whiteColor,
              ),
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            return _getRow(ActivityStatus.likes);
          }, childCount: 2),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(left: 30, top: 20),
            child: Text(
              'Today',
              style: TextStyle(
                fontFamily: 'GB',
                fontSize: 16,
                color: whiteColor,
              ),
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            return _getRow(ActivityStatus.followBack);
          }, childCount: 5),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(left: 30, top: 20),
            child: Text(
              'This week',
              style: TextStyle(
                fontFamily: 'GB',
                fontSize: 16,
                color: whiteColor,
              ),
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            return _getRow(ActivityStatus.following);
          }, childCount: 10),
        ),
      ],
    );
  }

  Widget _getRow(ActivityStatus status) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 18),
      child: Row(
        children: [
          Container(
            height: 6,
            width: 6,
            decoration: BoxDecoration(shape: BoxShape.circle, color: pinkColor),
          ),
          SizedBox(width: 7),
          SizedBox(
            height: 40,
            width: 40,
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(10.0)),
              child: FittedBox(
                fit: BoxFit.cover,
                child: Image.asset('assets/images/profile.png'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'amirahmadadibii',
                    style: TextStyle(
                      fontFamily: 'GB',
                      fontSize: 12,
                      color: whiteColor,
                    ),
                  ),
                  SizedBox(width: 5),
                  Text(
                    'Started following',
                    style: TextStyle(
                      fontFamily: 'GM',
                      fontSize: 12,
                      color: lightGreyColor,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    'you',
                    style: TextStyle(
                      fontFamily: 'GB',
                      fontSize: 12,
                      color: lightGreyColor,
                    ),
                  ),
                  SizedBox(width: 5),
                  Text(
                    '3min',
                    style: TextStyle(
                      fontFamily: 'GM',
                      fontSize: 12,
                      color: whiteColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Spacer(),
          _getActionActivityRow(status),
        ],
      ),
    );
  }

  Widget _getActionActivityRow(ActivityStatus status) {
    switch (status) {
      case ActivityStatus.followBack:
        return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: pinkColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6.0),
            ),
            foregroundColor: whiteColor,
            textStyle: TextStyle(fontFamily: 'GB', fontSize: 16),
          ),
          onPressed: () {},
          child: Text('Follow'),
        );
      case ActivityStatus.following:
        return OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            side: BorderSide(color: lightGreyColor, width: 2),
            foregroundColor: lightGreyColor,
            minimumSize: const Size(70, 36),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          ),
          child: Text(
            'Message',
            style: TextStyle(fontFamily: 'GB', fontSize: 12.0),
          ),
        );
      case ActivityStatus.likes:
        return SizedBox(
          height: 40,
          width: 40,
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
            child: FittedBox(
              fit: BoxFit.cover,
              child: Image.asset('assets/images/item1.png'),
            ),
          ),
        );
    }
  }
}
