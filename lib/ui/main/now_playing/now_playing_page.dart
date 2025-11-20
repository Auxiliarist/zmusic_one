import 'package:flutter/material.dart';
import 'package:watch_it/watch_it.dart';

class NowPlayingPage extends StatelessWidget with WatchItMixin {
  const NowPlayingPage({super.key});
  @override
  Widget build(BuildContext context) {
    enableTracing();
    // Hardcoded data
    final String songTitle = "Song Title";
    final String artistName = "Artist Name";
    final String albumName = "Album Name";
    final String releaseYear = "2023";
    final String elapsedTime = "1:23";
    final String totalDuration = "3:45";

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      decoration: BoxDecoration(
        backgroundBlendMode: BlendMode.darken,
        gradient: LinearGradient(begin: AlignmentGeometry.topCenter,
        end: AlignmentGeometry.bottomCenter, 
        // transform: GradientRotation(1),
        colors: [ Theme.of(context).colorScheme.primaryContainer, Colors.black54])
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(0, 215, 161, 161),
          leading: Transform.translate(offset: const Offset(-10, 0), child: IconButton(hoverColor: Colors.transparent,highlightColor: Colors.transparent, splashColor: Colors.transparent, onPressed: (){}, icon: const Icon(Icons.keyboard_arrow_down))),
          // title: Text('Now Playing'),
          //backgroundColor: Colors.black,
          elevation: 0,
        ),
        body: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 4,
              // Album Art as solid color
              child: Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(vertical: 30),
                //width: maxAlbumArtSize,
                //height: maxAlbumArtSize,
                decoration: BoxDecoration(
                  color: Colors.grey[300], // Solid color placeholder
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Column(
                  spacing: 5, 
                  children: [
                    // Song Details
                    Text(
                      songTitle,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 211, 209, 209)),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      artistName,
                      style: TextStyle(fontSize: 16, color: const Color.fromARGB(255, 222, 219, 219)),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      "$albumName • $releaseYear",
                      style: TextStyle(fontSize: 14, color: const Color.fromARGB(255, 222, 219, 219)),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 15,),
                    // Slider for seeking
                    Column(
                      children: [
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            overlayShape: SliderComponentShape.noThumb
                          ),
                          child: Slider(
                            value: 0.3, // Hardcoded value for demo
                            onChanged: (value) {
                              // No functionality, just UI
                            },
                          ),
                        ),
                        // Elapsed and Total Time
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              elapsedTime,
                              style: TextStyle(fontSize: 12, color: const Color.fromARGB(255, 222, 219, 219)),
                            ),
                            Text(
                              totalDuration,
                              style: TextStyle(fontSize: 12, color: const Color.fromARGB(255, 222, 219, 219)),
                            ),
                          ],
                        ),
                        //const SizedBox(height: 12),
                        // Control Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            IconButton(
                              icon: Icon(Icons.shuffle),
                              color: Colors.white,
                              iconSize: 24,
                              onPressed: () {},
                            ),
                            IconButton(
                              icon: Icon(Icons.skip_previous),
                              color: Colors.white,
                              iconSize: 24,
                              onPressed: () {},
                            ),
                            // Play/Pause toggle button
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                              ),
                              child: IconButton(
                                icon: Icon(Icons.play_arrow),
                                color: Colors.white,
                                iconSize: 36,
                                onPressed: () {},
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.skip_next),
                              color: Colors.white,
                              iconSize: 24,
                              onPressed: () {},
                            ),
                            IconButton(
                              icon: Icon(Icons.loop),
                              color: Colors.white,
                              iconSize: 24,
                              onPressed: () {},
                            ),
                          ],
                        ),
                        //const SizedBox(height: 25),
                      ],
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
}
/*
import 'package:flutter/material.dart';

class NowPlayingPage extends StatelessWidget {
  const NowPlayingPage({super.key});
  @override
  Widget build(BuildContext context) {
    // Hardcoded data
    final String songTitle = "Song Title";
    final String artistName = "Artist Name";
    final String albumName = "Album Name";
    final String releaseYear = "2023";
    //final String albumArtUrl =
        //'https://via.placeholder.com/300x300.png?text=Album+Art'; // placeholder image
    final String elapsedTime = "1:23";
    final String totalDuration = "3:45";

    final screenHeight = MediaQuery.heightOf(context);
    final screenWidth = MediaQuery.widthOf(context);

    // Calculate maximum size for the square album art
    // Limit to 40% of screen height or width, whichever is smaller
    final double maxAlbumArtSize = (screenWidth * 0.4 < screenHeight * 0.4)
        ? screenHeight * 0.4
        : screenWidth * 0.4;

    return Scaffold(
      //backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Now Playing'),
        //backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Album Art as solid color
            Container(
              width: maxAlbumArtSize,
              height: maxAlbumArtSize,
              decoration: BoxDecoration(
                color: Colors.grey[300], // Solid color placeholder
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            SizedBox(height: 12),
            // Song Details
            Text(
              songTitle,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 4),
            Text(
              artistName,
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 2),
            Text(
              "$albumName • $releaseYear",
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 12),

            // Slider for seeking
            Slider(
              value: 0.3, // Hardcoded value for demo
              onChanged: (value) {
                // No functionality, just UI
              },
            ),

            // Elapsed and Total Time
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    elapsedTime,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  Text(
                    totalDuration,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),

            // Control Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: Icon(Icons.shuffle),
                  iconSize: 24,
                  onPressed: () {},
                ),
                IconButton(
                  icon: Icon(Icons.skip_previous),
                  iconSize: 24,
                  onPressed: () {},
                ),
                // Play/Pause toggle button
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black,
                  ),
                  child: IconButton(
                    icon: Icon(Icons.play_arrow),
                    color: Colors.white,
                    iconSize: 30,
                    onPressed: () {},
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.skip_next),
                  iconSize: 24,
                  onPressed: () {},
                ),
                IconButton(
                  icon: Icon(Icons.loop),
                  iconSize: 24,
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
*/