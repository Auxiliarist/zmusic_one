import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:watch_it/watch_it.dart';
import 'package:zmusic_one/ui/router/app_router.dart';

class ArtistsTab extends StatelessWidget {
  const ArtistsTab({super.key});

  final List<String> artists = const [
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
  // add fade to artist image bottom and put text there
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverGrid.builder(
          itemCount: artists.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 1,
            crossAxisSpacing: 1,
            mainAxisExtent: MediaQuery.heightOf(context) * 0.25,
          ),
          itemBuilder: (context, index) {
            final artist = artists[index];
            return InkWell(
              onTap: () {
                print('artist $artist was clicked');
                di<AppRouter>().navigate(const NamedRoute('ArtistPage'));
                // context.router.root.push(const NamedRoute('artistPage'));
              },
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ShaderMask(
                    blendMode: BlendMode.dstIn,
                    shaderCallback: (bounds) {
                      return const LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [Colors.transparent, Colors.black, Colors.black],
                        stops: [0.0, 0.7, 1.0],
                      ).createShader(bounds);
                    },
                    child: Image.asset(
                      'assets/images/intrinsic.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Align(
                    alignment: AlignmentGeometry.bottomCenter, 
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 4.0),
                      child: Text("lolLOLO"),
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

//Image.asset('assets/images/intrinsic.jpg',