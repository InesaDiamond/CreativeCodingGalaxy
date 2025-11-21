class NebulaTexture {

  int size;
  float inc;

  NebulaTexture(int size, float inc) {
    this.size = size;
    this.inc = inc;
  }

// Creates the texture for the nebula
  PGraphics generate() {
    PGraphics pg = createGraphics(size, size, P2D);
    pg.beginDraw();
    pg.loadPixels();

    int x = 0;
    int y = 0;

    float yoff = 0;

    loadPixels();
    
    // Perlin noise
    for (y = 0; y < height; y++) {
      float xoff = 0;
      for (x = 0; x < width; x++) {

        float r = noise(xoff, yoff);
        int col = color(r*255);

        pg.pixels[x + y * width] = col;

        xoff += inc;
      }
      yoff += inc;
    }

    pg.updatePixels();
    pg.endDraw();
    return pg;
  }
}
