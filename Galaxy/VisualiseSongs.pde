class Song {

  int hour;
  String genre;
  PVector pos;

  Song(int hour, String genre) {
    this.hour = hour;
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

    float spread = 200; // Change later maybe

    for (Song s : songs) {
      PVector basePos; // Base position

      int hour = s.hour;

      // Find time of day
      if (hour >= 6 && hour < 12) {
        basePos = morningPos;
      } else if (hour >= 12 && hour < 18) {
        basePos = dayPos;
      } else if (hour >= 18 && hour < 24) {
        basePos = eveningPos;
      } else {
        basePos = nightPos;
      }

      /*
       Random point inside sphere
       Power to stop stars all clumping in the centre
       */
      PVector offset = PVector.random3D();
      offset.mult(pow(random(1), 0.6) * spread);

      s.pos = PVector.add(basePos, offset);
    }
  }

  // Give each star a colour based on genre
  color genreColour(String g) {
    if (g.equals("Pop")) return color(200, 0, 255);
    if (g.equals("Rock")) return color(255, 0, 0);
    if (g.equals("Indie")) return color(255, 255, 0);
    if (g.equals("Electronic")) return color(0, 255, 200);

    return color(200); // Gray if unknown
  }

  void drawStar(color colour, float size) {

    blendMode(BLEND);

    fill(colour);
    noStroke();

    beginShape();
    vertex(0, -size); // top
    vertex(size * 0.15, -size * 0.25);
    vertex(size * 0.6, 0); // right
    vertex(size * 0.15, size * 0.25);
    vertex(0, size); // bottom
    vertex(-size * 0.15, size * 0.25);
    vertex(-size * 0.6, 0); // left
    vertex(-size * 0.15, -size * 0.25);
    endShape(CLOSE);

    blendMode(ADD);
  }

  // Places the "stars" in the correct place
  void visualise(float camAngle, float t) {

    for (Song s : songs) {

      pushMatrix();

      translate(s.pos.x, s.pos.y, s.pos.z);

      color colour = genreColour(s.genre);

      rotateY(-camAngle);

      // Star shrink and expand
      float twinkle = 1 + 0.4 * sin(t * 7 + s.pos.x * 0.1 + s.pos.y * 0.1);
      float starSize = 4 * twinkle;

      drawStar(colour, starSize);
      drawStar(color(255, 255, 255, 230), starSize * 0.83);

      popMatrix();
    }
  }
}
