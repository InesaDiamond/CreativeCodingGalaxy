int NUM_QUADS = 30;
float DEPTH = 700;  // Spaces quads apart more
int SIZE_QUADS = 400;

float t = 0;
float ROT_SPEED = 0.01;

NebulaTexture neb;
PGraphics nebTex;


void setup() {
  size(800, 600, P3D);
  windowMove(800, 100);  // Del this later, just so I don't have to move the window cos I'm lazy
  blendMode(ADD);
  smooth(10);

  neb = new NebulaTexture(400, 0.02, 4, 120);  // 400 works best
  nebTex = neb.generate();
}

void draw() {
  background(0);
  t += ROT_SPEED;

  rotateY(0.07);
  rotateX(-0.3);

  rectMode(CENTER);
  noStroke();

  translate(width / 2, height / 2, 0);  // Centre everything

  for (int i = 0; i < NUM_QUADS; i++) {
    float normDepth = map(i, 0, NUM_QUADS - 1, -0.5, 0.5);  // Normalise depth value - takes each quads index i and converts it into a number between -0.5 and +0.5
    float wobble = 30 * sin(normDepth * 3 + t);  // Vertical wobble for the quad

    pushMatrix();
    rotateZ(normDepth);
    
    translate(0, wobble, normDepth * DEPTH);
    float quadSize = SIZE_QUADS * (1 + 0.1 * sin(normDepth * 3 + t));  // Makes it look like it's moving fowards/back - changed size instead of z because changing z would make the spacing inconsistent

    float colourIncrement = map(i, 0, NUM_QUADS, 0, 1);
    int colourFrom = color(100, 100, 255);
    int colourTo = color(255, 100, 200);
    int colour = lerpColor(colourFrom, colourTo, colourIncrement);  // Creates a gradient - colour based on quad's pos

    imageMode(CENTER);
    tint(red(colour), green(colour), blue(colour), 90);  // Tint nebula
    image(nebTex, 0, 0, quadSize, quadSize);  // Nebula texture
    noTint();

    popMatrix();
  }
}
