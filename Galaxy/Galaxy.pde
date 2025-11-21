float t = 0;
float ROT_SPEED = 0.01;

NebulaTexture neb;
PGraphics nebTex;
CreateNebula pinkNeb;
CreateNebula blueNeb;


void setup() {
  size(800, 600, P3D);
  windowMove(800, 100);  // Del this later, just so I don't have to move the window cos I'm lazy
  blendMode(ADD);
  smooth(10);
  hint(DISABLE_DEPTH_TEST);

  neb = new NebulaTexture(400, 0.02, 4, 120);  // 400 works best
  nebTex = neb.generate();

  pinkNeb = new CreateNebula(
    30, // numQuads
    700, // depth
    400, // quadSize
    30, // wobbleAmount
    1, // rotateSpeedZ
    color(100, 100, 255),
    color(255, 100, 200),
    0, // x pos
    0, // y pos
    -0.3, // rotX
    0.07  // rotY
    );

  blueNeb = new CreateNebula(
    30, // numQuads
    700, // depth
    400, // quadSize
    30, // wobbleAmount
    2, // rotateSpeedZ
    color(50, 150, 255),
    color(50, 50, 255),
    200,
    200,
    0,
    0
    );
}

void draw() {
  background(0);
  t += ROT_SPEED;

  //rotateX(-0.3);
  //rotateY(0.07);

  rectMode(CENTER);
  noStroke();

  translate(width / 2 - 50, height / 2 - 50, 0);  // Centre everything then translate slightly up and left

  pinkNeb.create(nebTex, t);
  blueNeb.create(nebTex, t);
}
