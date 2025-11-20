import 'package:phonic/phonic.dart';
import 'package:zmusic_one/data/models/metadata/i_metadata.dart';

class PhonicMetada implements IMetadata {
  final PhonicAudioFile _data;
  final String _path;

  // Private constructor
  // The private constructor takes the *already-fetched* data.
  PhonicMetada._internal(this._data, this._path);

  // Static async factory method
  // This method handles the async logic and takes the initial parameter.
  static Future<PhonicMetada> create(String path) async {
    // Simulate an asynchronous operation (e.g., fetching data)
    await Future.delayed(Duration(seconds: 2));
    final PhonicAudioFile fetchedData = await Phonic.fromFile(path);
    return PhonicMetada._internal(fetchedData, path);
  }

  PhonicAudioFile get data => _data;
  String get path => _path;
  
  @override
  String getAlbumArtist() {
    return _data.getTag(TagKey.albumArtist)?.value ?? '';
  }
  
  @override
  String getAlbumName() {
    return _data.getTag(TagKey.album)?.value ?? '';
  }
  
  @override
  String getArtist() {
    return _data.getTag(TagKey.artist)?.value ?? '';
  }
  
  @override
  List<String> getGenres() {
    final genreTag = _data.getTag(TagKey.genre) as GenreTag?;
    return genreTag?.value ?? <String>[];
  }
  
  @override
  String getTitle() {
    return _data.getTag(TagKey.title)?.value ?? '';
  }
  
  @override
  int getTrackNumber() {
    return (_data.getTag(TagKey.trackNumber) as TrackNumberTag?)?.value ?? 0;
  }
  
  @override
  int getYear() {
    return (_data.getTag(TagKey.year) as YearTag?)?.value ?? 0;
  }
}

/*
// Usage
Future<void> main() async {
  // Pass a variable parameter to the factory method.
  final config1 = await ConfigManager.create('user123');
  print('User ID: ${config1.userId}, API Token: ${config1.apiToken}');

  final config2 = await ConfigManager.create('another_user');
  print('User ID: ${config2.userId}, API Token: ${config2.apiToken}');
}
*/