class Song {

  String timeOfDay;
  String genre;

  Song(String timeOfDay, String genre) {
    this.timeOfDay = timeOfDay;
    this.genre = genre;
  }
}


class VisualiseSongs {

  ArrayList<Song> songs;

  VisualiseSongs(ArrayList<Song> songs) {
    this.songs = songs;
  }

  void visualise() {
    println("Number of songs: " + songs.size());
  }
}
