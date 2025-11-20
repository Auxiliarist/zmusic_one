import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

//TODO: Just have Image, Then Details (albums, songs, duration), 
// Then Horizantal Album List, Then List of songs by date.
// Dont do the description of artist, Remove FAB

class ArtistPage extends StatelessWidget {
  const ArtistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
        slivers: [ 
          SliverPersistentHeader(
            pinned: true,
            delegate: ArtistPageHeader(
              expandedHeight: MediaQuery.heightOf(context) * 0.45,
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.heightOf(context) * 0.15,),
          ),
          SliverFillRemaining(child: Container(color: Colors.amber,),)
      ]
    );
  }
}

class ArtistPageHeader implements SliverPersistentHeaderDelegate {
  double expandedHeight;

  ArtistPageHeader({required this.expandedHeight});
  
  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    double shrinkPercentage = min(1, shrinkOffset / (maxExtent - minExtent));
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
              child: Image.asset(
                'assets/images/intrinsic.jpg',
                fit: BoxFit.cover,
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
              IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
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
                        child: const Icon(Icons.play_arrow_rounded),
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
                                    "Zabriskie",
                                    style: TextStyle(fontSize: 29),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [Text("1 album * 9 songs * 36 min")],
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