class CreateNebula {

  int numQuads;
  float depth;
  float sizeQuads;
  float wobbleAmount;
  float wobbleSpeed;
  float rotSpeedZ;
  float tDisplacement;

  color colourFrom, colourTo;

  float xPos;
  float yPos;
  float zPos;

  float rotX;
  float rotY;

  CreateNebula(int numQuads, float depth, float sizeQuads,
    float wobbleAmount, float wobbleSpeed, float rotSpeedZ, float tDisplacement,
    color colourFrom, color colourTo,
    float xPos, float yPos, float zPos,
    float rotX, float rotY) {

    this.numQuads = numQuads;
    this.depth = depth;
    this.sizeQuads = sizeQuads;
    this.wobbleAmount = wobbleAmount;
    this.wobbleSpeed = wobbleSpeed;
    this.rotSpeedZ = rotSpeedZ;
    this.tDisplacement = tDisplacement;

    this.colourFrom = colourFrom;
    this.colourTo = colourTo;

    this.xPos = xPos;
    this.yPos = yPos;
    this.zPos = zPos;

    this.rotX = rotX;
    this.rotY = rotY;
  }

  void create(PGraphics nebTex, float t, float camAngle) {

    pushMatrix();
    translate(xPos, yPos, zPos);

    // Always face the camera
    rotateY(-camAngle);

    rotateY(rotY);
    rotateX(rotX);

    for (int i = 0; i < numQuads; i++) {

      float normDepth = map(i, 0, numQuads - 1, -0.5, 0.5);  // Normalise depth value - takes each quads index i and converts it into a number between -0.5 and +0.5
      float wobble = wobbleAmount * sin(normDepth * wobbleSpeed + t + tDisplacement);  // Vertical wobble for the quad

      pushMatrix();
      rotateZ(normDepth * rotSpeedZ);

      translate(0, wobble, normDepth * depth);

      float quadSize = sizeQuads * (1 + 0.1 * sin(normDepth * 3 + t + tDisplacement));  // Makes it look like it's moving fowards/back - changed size instead of z because changing z would make the spacing inconsistent

      float colourIncrement = map(i, 0, numQuads, 0, 1);
      int c = lerpColor(colourFrom, colourTo, colourIncrement);  // Creates a gradient - colour based on quad's pos

      imageMode(CENTER);
      tint(red(c), green(c), blue(c), 90);  // Tint nebula
      image(nebTex, 0, 0, quadSize, quadSize);  // Nebula texture
      noTint();

      popMatrix();
    }
    popMatrix();
  }
}
