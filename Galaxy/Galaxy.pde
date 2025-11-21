float t = 0;
float ROT_SPEED = 0.01;

NebulaTexture neb;
PGraphics nebTex;
CreateNebula createNeb;


void setup() {
  size(800, 600, P3D);
  windowMove(800, 100);  // Del this later, just so I don't have to move the window cos I'm lazy
  blendMode(ADD);
  smooth(10);

  neb = new NebulaTexture(400, 0.02, 4, 120);  // 400 works best
  nebTex = neb.generate();
  
  createNeb = new CreateNebula(
    30, // numQuads
    700,  // depth
    400,  // quadSize
    30,  // wobbleAmount
    1.0,  // rotateSpeedZ
    color(100, 100, 255),
    color(255, 100, 200)
  );
}

void draw() {
  background(0);
  t += ROT_SPEED;

  rotateY(0.07);
  rotateX(-0.3);

  rectMode(CENTER);
  noStroke();

  translate(width / 2, height / 2, 0);  // Centre everything

  createNeb.create(nebTex, t);
}
