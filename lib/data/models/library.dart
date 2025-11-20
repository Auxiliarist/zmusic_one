import 'package:zmusic_one/data/models/metadata/i_metadata.dart';

class Library {
  final List<Song> songs = [];
  final List<Playlist> playlists = [];

}

class Playlist {
  final String name;
  final List<Song> songs = [];

  Playlist(this.name);

  void addTrack(Song song) {
    songs.add(song);
  }
}

class Song {
  final String path;
  String title;
  String artist;
  String album;
  String albumArtist;
  List<String> genres;
  int? trackNumber;
  int? year;

  Song({
    required this.path,
    required this.title,
    required this.artist,
    required this.album,
    required this.albumArtist,
    required this.genres,
    this.trackNumber,
    this.year,
  });

  factory Song.fromAudioFile(String path, IMetadata audioFile){
    final title = audioFile.getTitle();
    final artist = audioFile.getArtist();
    final album = audioFile.getAlbumName();
    final albumArtist = audioFile.getAlbumArtist();
    final genres = audioFile.getGenres();
    final trackNumber = audioFile.getTrackNumber();
    final year = audioFile.getYear();

    return Song(
      path: path,
      title: title,
      artist: artist,
      album: album,
      albumArtist: albumArtist,
      genres: genres,
      trackNumber: trackNumber,
      year: year,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'path': path,
      'title': title,
      'artist': artist,
      'album': album,
      'albumArtist': albumArtist,
      'genres': genres,
      'trackNumber': trackNumber,
      'year': year,
    };
  }
}