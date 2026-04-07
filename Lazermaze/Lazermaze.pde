ArrayList<Laser> lasers;

float x = 200;
float y = 200;
float speed = 3;
int boxSize = 15;


void setup() {
  size(400, 400);
  frameRate = 60; 
  
  lasers = new ArrayList<Laser>();

  // Create lasers (mix of horizontal + vertical)
  for (int i = 0; i < 3; i++) {
    lasers.add(new Laser(random(height), random(2, 5), false)); // horizontal
    lasers.add(new Laser(random(width), random(2, 5), true));  // vertical
  }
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

  // Draw player
  noStroke();
  fill(0);
  rect(x, y, boxSize, boxSize);
  
  // Lasers
    for (int i = 0; i < lasers.size(); i++) {
      Laser l = lasers.get(i);
      l.update();
      l.display();
    }
}
