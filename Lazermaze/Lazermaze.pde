float x = 200;
float y = 200;
float speed = 3;
int boxSize = 15;

void setup() {
  size(400, 400);
  frameRate(60); // also fixed this
}

void draw() {
  background(#FFFFFF);
  noStroke();

  // Movement
  if (keyPressed) {
    if (key == 'w' || key == 'W') y -= speed;
    if (key == 's' || key == 'S') y += speed;
    if (key == 'a' || key == 'A') x -= speed;
    if (key == 'd' || key == 'D') x += speed;
  }

  // Keep inside screen (corrected)
  x = constrain(x, 0, width - boxSize);
  y = constrain(y, 0, height - boxSize);

  // ALWAYS draw the box
  fill(#000000);
  rect(x, y, boxSize, boxSize);
}
