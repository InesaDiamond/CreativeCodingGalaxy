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
    pg.loadPixels();

    int x = 0;
    int y = 0;

    float yoff = 0;

    loadPixels();

    // Perlin noise
    for (y = 0; y < height; y++) {
      float xoff = 0;
      for (x = 0; x < width; x++) {

        float n = noise(xoff, yoff);

        // Normalise cords between -1 to 1, with 0 as the centre - for some reason maths doesn't work when i do it on the same line so have to use u1 and v1
        float u1 = x - size / 2;
        float u = u1 / (size / 2);
        float v1 = y - size / 2;
        float v = v1 / (size / 2);
        
        float r2 = u*u + v*v;

        float mask = exp(-r2 * 3);  // fade out at edges - with fade factor

        int brightness = int(mask * n * 255);

        int col = color(brightness, brightness, brightness);

        pg.pixels[x + y * width] = col;

        xoff += inc;
      }
      yoff += inc;
    }

    pg.updatePixels();
    return pg;
  }
}
