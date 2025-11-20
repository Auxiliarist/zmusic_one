import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class AlbumPage extends StatelessWidget {
  const AlbumPage({super.key});

  final List<String> songs = const [
    "Song 1",
    "Song 2",
    "Song 3",
    "Song 4",
    "Song 5",
    "Song 6",
    "Song 7",
    "Song 8",
    "Song 9",
    "Song 10",
    "Song 11",
    "Song 12",
    "Song 13",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          // These are the slivers that show up in the "outer" scroll view.
          return [
            SliverOverlapAbsorber(
              // This widget takes the overlapping behavior of the SliverAppBar,
              // and redirects it to the SliverOverlapInjector below. If it is
              // missing, then it is possible for the nested "inner" scroll view
              // below to end up under the SliverAppBar even when the inner
              // scroll view thinks it has not been scrolled.
              // This is not necessary if the "headerSliverBuilder" only builds
              // widgets that do not overlap the next sliver.
              handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
              sliver: SliverPersistentHeader(
                pinned: true,
                delegate: AlbumPageHeader(
                  expandedHeight: MediaQuery.heightOf(context) * 0.45,
                ),
              ),
            ),
          ];
        },
        body: Builder(
          // This Builder is needed to provide a BuildContext that is "inside"
          // the NestedScrollView, so that sliverOverlapAbsorberHandleFor() can
          // find the NestedScrollView.
          builder: (BuildContext context) {
            return CustomScrollView(
              physics: ClampingScrollPhysics(),
              // The "controller" and "primary" members should be left
              // unset, so that the NestedScrollView can control this
              // inner scroll view.
              // If the "controller" property is set, then this scroll
              // view will not be associated with the NestedScrollView.
              // The PageStorageKey should be unique to this ScrollView;
              // it allows the list to remember its scroll position when
              // the tab view is not on the screen.
              slivers: [
                SliverOverlapInjector(
                  handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                    context,
                  ),
                ),
                // In this example, the inner scroll view has
                // fixed-height list items, hence the use of
                // SliverFixedExtentList. However, one could use any
                // sliver widget here, e.g. SliverList or SliverGrid.
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    childCount: songs.length,
                    (BuildContext context, int index) {
                      final song = songs[index];
                      // This builder is called for each child.
                      // In this example, we just number each list item.
                      return ListTile(
                        // contentPadding: EdgeInsets.only(bottom: 1),
                        leading: SizedBox(
                          width: 40,
                          height: 40,

                          child: Center(child: Text((index + 1).toString())),
                        ),
                        title: Text(song),
                        subtitle: Text(song),
                        trailing: PopupMenuButton<int>(
                          icon: Icon(Icons.more_vert, color: Colors.white),
                          onSelected: (value) {
                            // Handle menu selection
                          },
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              value: 0,
                              child: Text('Add to Playlist'),
                            ),
                            PopupMenuItem(value: 1, child: Text('Delete')),
                          ],
                        ),
                        onTap: () {
                          // Your click event code
                          print('Clicked on $song');
                          // e.g., navigate to a detail page or show options
                          // controller.open();
                        },
                      );
                    },
                  ),
                ),
                //Space for SlideUpMenu, make conditional
                SliverToBoxAdapter(
                  child: SizedBox(height: MediaQuery.heightOf(context) * 0.1),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class AlbumPageHeader implements SliverPersistentHeaderDelegate {
  double expandedHeight;

  AlbumPageHeader({required this.expandedHeight});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    //expandedHeight
    // = MediaQuery.heightOf(context);
    double shrinkPercentage = min(1, shrinkOffset / (maxExtent - minExtent));
    // print(shrinkPercentage);
    return Material(
      elevation: 0,
      shadowColor: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedOpacity(
            duration: const Duration(milliseconds: 150),
            opacity: 1 - shrinkPercentage,
            child: ShaderMask(
              blendMode: BlendMode.dstIn,
              shaderCallback: (bounds) {
                return const LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  stops: [0.0, 0.7, 1.0],
                  colors: [Colors.transparent, Colors.black, Colors.black],
                ).createShader(bounds);
              },
              child: Hero(
                //placeholderBuilder: (context, heroSize, child) => SizedBox.shrink(),
                tag: 'testtag0',
                child: Image.asset(
                  'assets/images/intrinsic.jpg',
                  fit: BoxFit.cover,
                ),
              )
            ),
          ),
          AppBar(
            title: Visibility(
              visible: shrinkPercentage > 0.95 ? true : false,
              child: Text("Cylinders"),
            ),
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            //leading: BackButton(),
            actions: [
              PopupMenuButton<int>(
                //icon: Icon(Icons.more_vert, color: Colors.white),
                onSelected: (value) {
                  // Handle menu selection
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 0,
                    child: Text('Add to Playlist'),
                  ),
                  PopupMenuItem(
                    value: 1,
                    child: Text('Delete'),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              ConstrainedBox(
                constraints: BoxConstraints.tightFor(
                  height: max(kToolbarHeight, 190 * (1 - shrinkPercentage)),
                ),
                child: FittedBox(
                  alignment: Alignment.bottomRight,
                  fit: BoxFit.none,
                  child: Container(
                    padding: EdgeInsets.only(right: 20),
                    //width: 200,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 150),
                      opacity: clampDouble(
                        pow(1 - shrinkPercentage, 2).toDouble(),
                        0,
                        1,
                      ),
                      curve: Curves.decelerate,
                      child: FloatingActionButton(
                        heroTag: null,
                        mini: true,
                        shape: const CircleBorder(),
                        onPressed: () {},
                        child: const Icon(Icons.shuffle),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    if (shrinkPercentage != 1)
                      Opacity(
                        opacity: 1 - shrinkPercentage,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Scaffold(
                            body: Visibility(
                              visible:
                                  shrinkPercentage * 100 <
                                      100 * (1 - shrinkPercentage)
                                  ? true
                                  : false,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Cylinders",
                                    style: TextStyle(fontSize: 29),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [Text("2014 * 9 songs * 36 min")],
                                  ),
                                ],
                              ),
                            ),
                            backgroundColor: Colors.transparent,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => expandedHeight;

  @override
  double get minExtent => kToolbarHeight;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }

  @override
  PersistentHeaderShowOnScreenConfiguration? get showOnScreenConfiguration =>
      null;

  @override
  FloatingHeaderSnapConfiguration? get snapConfiguration => null;

  @override
  OverScrollHeaderStretchConfiguration? get stretchConfiguration => null;

  @override
  TickerProvider? get vsync => null;
}

class FlexSpaceWidget extends StatelessWidget {
  const FlexSpaceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Padding(
            padding: EdgeInsetsGeometry.only(bottom: 20),
            child: Image.asset(
              'assets/images/intrinsic.jpg',
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          bottom: 1,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FloatingActionButton.small(onPressed: () {}),
              FloatingActionButton.small(onPressed: () {}),
            ],
          ),
        ),
      ],
    );
  }
}
