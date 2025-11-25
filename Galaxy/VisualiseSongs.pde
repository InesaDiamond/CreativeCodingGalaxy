class Song {

  String timeOfDay;
  String genre;
  PVector pos;

  Song(String timeOfDay, String genre) {
    this.timeOfDay = timeOfDay;
    this.genre = genre;
    pos = null;
  }
}


class VisualiseSongs {

  ArrayList<Song> songs;
  PVector morningPos, dayPos, eveningPos, nightPos;

  VisualiseSongs(ArrayList<Song> songs,
    PVector morningPos,
    PVector dayPos,
    PVector eveningPos,
    PVector nightPos) {

    this.songs = songs;
    this.morningPos = morningPos;
    this.dayPos = dayPos;
    this.eveningPos = eveningPos;
    this.nightPos = nightPos;

    assignPositions();
  }

  // Assign permanent random positions to each song within correct nebula
  void assignPositions() {

    float spread = 120; // Change later maybe

    for (Song s : songs) {
      PVector basePos; // Base position

      if (s.timeOfDay.equals("Morning")) basePos = morningPos;
      else if (s.timeOfDay.equals("Day")) basePos = dayPos;
      else if (s.timeOfDay.equals("Evening")) basePos = eveningPos;
      else basePos = nightPos;

      float rx = random(-spread, spread);
      float ry = random(-spread, spread);
      float rz = random(-spread, spread);

      s.pos = new PVector(basePos.x + rx, basePos.y + ry, basePos.z + rz);
    }
  }
  
  // Give each star a colour based on genre
  color genreColour(String g) {
    if (g.equals("Pop")) return color(255, 150, 220);
    if (g.equals("Rock")) return color(255, 120, 80);
    if (g.equals("Indie")) return color(120, 200, 255);

    return color(200); // Gray if unknown
  }


  // Places the "stars" in the correct place
  void visualise() {

    for (Song s : songs) {

      pushMatrix();

      translate(s.pos.x, s.pos.y, s.pos.z);

      noStroke();
      fill(genreColour(s.genre));
      sphere(4);

      popMatrix();
    }
  }
}
