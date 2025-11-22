class NebulaTexture {

  int size;
  float inc;
  float fadeFac;
  int brightFac;

  NebulaTexture(int size, float inc, float fadeFac, int brightFac) {
    this.size = size;
    this.inc = inc;
    this.fadeFac = fadeFac;
    this.brightFac = brightFac;
  }

  // Creates the texture for the nebula
  PGraphics generate() {
    PGraphics pg = createGraphics(size, size, P2D);

    pg.beginDraw();
    pg.loadPixels();

    int x = 0;
    int y = 0;

    float yoff = 0;

    // Perlin noise
    for (y = 0; y < pg.height; y++) {
      float xoff = 0;
      for (x = 0; x < pg.width; x++) {

        float n = noise(xoff, yoff);

        // Normalise cords between -1 to 1, with 0 as the centre - for some reason maths doesn't work when i do it on the same line so have to use u1 and v1
        float u1 = x - pg.width / 2;
        float u = u1 / (pg.width / 2);  // dev by 1.5 to make it wider
        float v1 = y - pg.height / 2;
        float v = v1 / (pg.height / 2);

        float r2 = u*u + v*v;

        float mask = exp(-r2 * fadeFac);  // fade out at edges - with fade factor

        float nContast = pow(n, 1.2);
        float alpha = mask * nContast * brightFac;

        int col = color(255, 255, 255, alpha);

        pg.pixels[x + y * pg.width ] = col;

        xoff += inc;
      }
      yoff += inc;
    }

    pg.updatePixels();
    pg.endDraw();
    return pg;
  }
}
