int NUM_QUADS = 40;
float DEPTH = 700;  // Spaces quads apart more
float SIZE_QUADS = 200;  

float t = 0;
float ROT_SPEED = 0.02;

void setup() {
  size(800, 800, P3D);
  windowMove(800, 100);  // Del this later, just so I don't have to move the window cos I'm lazy
}

void draw() {
  background(0);
  t += ROT_SPEED;

  rectMode(CENTER);
  noStroke();
  fill(200, 50, 150, 70);

  translate(width/2, height/2, 0);  // Centre everything

  for (int i = 0; i < NUM_QUADS; i++) {
    float normDepth = map(i, 0, NUM_QUADS - 1, -0.5, 0.5);  // Normalise depth value - takes each quads index i and converts it into a number between -0.5 and +0.5
    float wobble = 30 * sin(normDepth*3 + t);  // Vertical wobble for the quad

    pushMatrix();
    translate(0, wobble, normDepth * DEPTH);
    float quadSize = SIZE_QUADS * (1.0 + 0.1*sin(normDepth*3 + t));  // Makes it look like it's moving fowards/back - changed size instead of z because changing z would make the spacing inconsistent

    rect(0, 0, quadSize, quadSize);
    popMatrix();
  }
}
