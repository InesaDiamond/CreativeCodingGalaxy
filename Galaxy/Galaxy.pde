float t = 0;
float ROT_SPEED = 0.01;

int NUM_STARS = 500;
float[] starPosX = new float[NUM_STARS];
float[] starPosY = new float[NUM_STARS];
float[] starPosZ = new float[NUM_STARS];

float CAM_DIST = 1000;
float CAM_SPEED = 0.005;
float camAngle = 0;

PVector morningPos;
PVector dayPos;
PVector eveningPos;
PVector nightPos;

NebulaTexture neb;
PGraphics nebTex;
CreateNebula pinkNeb;
CreateNebula orangeNeb;
CreateNebula greenNeb;
CreateNebula blueNeb;

String[] songsData;
ArrayList<Song> songs = new ArrayList<Song>();
VisualiseSongs vis;

void setup() {
  size(1000, 1000, P3D);
  windowMove(800, 100);  // Del this later, just so I don't have to move the window cos I'm lazy
  pixelDensity(1);
  blendMode(ADD);
  smooth(5);
  hint(DISABLE_DEPTH_TEST);

  // Positions of each nebula
  morningPos = new PVector(-200, -200, -100);
  dayPos     = new PVector(200, -200, 100);
  eveningPos = new PVector(-200, 200, 100);
  nightPos   = new PVector(220, 230, -100);


  // Load data
  songsData = loadStrings("Songs.csv");

  for (String row : songsData) {
    String[] data = split(row, ',');
    String timeOfDay = data[0].trim();
    String genre = data[1].trim();

    Song s = new Song(timeOfDay, genre);
    songs.add(s);
  }


  // Visualising data
  vis = new VisualiseSongs(
    songs,
    morningPos,
    dayPos,
    eveningPos,
    nightPos
    );


  neb = new NebulaTexture(400, 0.02, 4, 120);  // 400 works best
  nebTex = neb.generate();

  // Nebulas
  pinkNeb = new CreateNebula(
    30, // numQuads
    700, // depth
    700, // quadSize
    40, // wobbleAmount
    2, // rotSpeedZ
    0, // tDisplacement
    color(100, 100, 255),
    color(255, 100, 200),
    -200, // x pos
    -200, // y pos
    -100, // z pos
    -0.15, // rotX
    0  // rotY
    );

  orangeNeb = new CreateNebula(
    30, // numQuads
    700, // depth
    700, // quadSize
    40, // wobbleAmount
    -2, // rotSpeedZ
    2, // tDisplacement
    color(150, 50, 50),
    color(200, 150, 50),
    200, // x pos
    -200, // y pos
    100, // z pos
    0, // rotX
    -0.2  // rotY
    );

  greenNeb = new CreateNebula(
    30, // numQuads
    700, // depth
    700, // quadSize
    40, // wobbleAmount
    -2,
    5,
    color(250, 200, 0),
    color(50, 255, 150),
    -200,
    200,
    100, // z pos
    0.2,
    0
    );

  blueNeb = new CreateNebula(
    30, // numQuads
    700, // depth
    750, // quadSize
    40, // wobbleAmount
    2.3,
    2,
    color(50, 200, 255),
    color(50, 50, 255),
    220,
    230,
    -100, // z pos
    0,
    0
    );
    
    
    for (int i = 0; i < NUM_STARS; i++) {
      starPosX[i] = random(300 - width, width - 300);
      starPosY[i] = random(300 - height, height - 300);
      starPosZ[i] = random(300 - CAM_DIST, CAM_DIST - 300);
    }
}

void draw() {
  background(0);
  t += ROT_SPEED;
  camAngle += CAM_SPEED;

  camera(width/2, height/2, CAM_DIST, width/2.0, height/2.0, 0, 0, 1, 0);

  rectMode(CENTER);
  noStroke();

  translate(width / 2, height / 2, 0);  // Centre everything

  rotateY(camAngle);

  pinkNeb.create(nebTex, t, camAngle);
  orangeNeb.create(nebTex, t, camAngle);
  greenNeb.create(nebTex, t, camAngle);
  blueNeb.create(nebTex, t, camAngle);

  vis.visualise(camAngle);
  
  for (int i = 0; i < NUM_STARS; i++) {
    pushMatrix();
    
    fill(255, 255, 255, 150);
    translate(starPosX[i], starPosY[i], starPosZ[i]);
    sphere(0.3);
    
    popMatrix();
    } 
  
}
