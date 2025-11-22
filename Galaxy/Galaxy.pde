float t = 0;
float ROT_SPEED = 0.01;

NebulaTexture neb;
PGraphics nebTex;
CreateNebula pinkNeb;
CreateNebula orangeNeb;
CreateNebula greenNeb;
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
    550, // quadSize
    20, // wobbleAmount
    1, // rotSpeedZ
    0, // tDisplacement
    color(100, 100, 255),
    color(255, 100, 200),
    -10, // x pos
    0, // y pos
    -0.4, // rotX
    0.1  // rotY
    );

  orangeNeb = new CreateNebula(
    30, // numQuads
    700, // depth
    600, // quadSize
    20, // wobbleAmount
    -2, // rotSpeedZ
    6, // tDisplacement
    color(150, 50, 50),
    color(200, 150, 50),
    370, // x pos
    -40, // y pos
    0.2, // rotX
    -0.2  // rotY
    );

  greenNeb = new CreateNebula(
    30, // numQuads
    700, // depth
    550, // quadSize
    20, // wobbleAmount
    -1,
    5,
    color(250, 200, 0),
    color(50, 255, 150),
    0,
    250,
    0.55,
    0.55
    );

  blueNeb = new CreateNebula(
    30, // numQuads
    700, // depth
    670, // quadSize
    20, // wobbleAmount
    1.3,
    2,
    color(50, 200, 255),
    color(50, 50, 255),
    330,
    320,
    -0.05,
    -0.6
    );
}

void draw() {
  background(0);
  t += ROT_SPEED;

  rectMode(CENTER);
  noStroke();

  translate(width / 2, height / 2, 0);  // Centre everything

  pinkNeb.create(nebTex, t);
  orangeNeb.create(nebTex, t);
  greenNeb.create(nebTex, t);
  blueNeb.create(nebTex, t);
}
