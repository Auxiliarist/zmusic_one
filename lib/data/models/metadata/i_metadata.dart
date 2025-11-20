abstract interface class IMetadata {
  String getTitle();
  String getArtist();
  String getAlbumName();
  String getAlbumArtist();
  List<String> getGenres();
  int getTrackNumber();
  int getYear();
}