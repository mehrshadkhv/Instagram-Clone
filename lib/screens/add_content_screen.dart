import 'package:instagram/constants/constants.dart';
import 'package:material_ui/material_ui.dart';

class AddContentScreen extends StatelessWidget {
  const AddContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBackgroundColor,
      body: SafeArea(
        child: Stack(
          alignment: AlignmentDirectional.bottomCenter,
          children: [
            _getWholeScrollingPart(),
            Container(
              height: 83,
              width: double.infinity,
              decoration: BoxDecoration(
                color: secondaryBackgroundColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 10, right: 18, left: 18),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Draft',
                      style: TextStyle(
                        color: pinkColor,
                        fontSize: 16,
                        fontFamily: 'GB',
                      ),
                    ),
                    Text(
                      'Gallery',
                      style: TextStyle(
                        color: whiteColor,
                        fontSize: 16,
                        fontFamily: 'GB',
                      ),
                    ),
                    Text(
                      'Take',
                      style: TextStyle(
                        color: whiteColor,
                        fontSize: 16,
                        fontFamily: 'GB',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getWholeScrollingPart() {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _getHeaderSection()),
        SliverToBoxAdapter(child: _getSelectedImageContainer()),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate((context, index) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: Image.asset('assets/images/item$index.png'),
                  ),
                ),
              );
            }, childCount: 10),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
          ),
        ),
        SliverPadding(padding: EdgeInsets.only(bottom: 83)),
      ],
    );
  }

  Widget _getHeaderSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 27),
      child: Row(
        children: [
          Text(
            'Post',
            style: TextStyle(
              fontFamily: 'GB',
              fontSize: 24.0,
              color: whiteColor,
            ),
          ),
          SizedBox(width: 10),
          Image.asset('assets/images/icon_arrow_down.png'),
          Spacer(),
          Text(
            'Next',
            style: TextStyle(
              fontFamily: 'GB',
              fontSize: 16.0,
              color: whiteColor,
            ),
          ),
          SizedBox(width: 5),
          Image.asset('assets/images/icon_arrow_right_box.png'),
        ],
      ),
    );
  }

  Widget _getSelectedImageContainer() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 5),
      height: 394,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(15.0)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(15.0)),
        child: FittedBox(
          fit: BoxFit.cover,
          child: Image.asset('assets/images/item8.png'),
        ),
      ),
    );
  }
}
