ArrayList<Laser> lasers;

float x = 200;
float y = 200;
float speed = 3;
int boxSize = 15;

boolean gameOver = false;
int score = 0;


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

  if (!gameOver) {

    // Movement
    if (keyPressed) {
      if (key == 'w' || key == 'W') y -= speed;
      if (key == 's' || key == 'S') y += speed;
      if (key == 'a' || key == 'A') x -= speed;
      if (key == 'd' || key == 'D') x += speed;
    }

    // Keep player inside screen
    x = constrain(x, 0, width - boxSize);
    y = constrain(y, 0, height - boxSize);

    // Draw player
    noStroke();
    fill(0);
    rect(x, y, boxSize, boxSize);

    // Score
    score++;
    fill(0);
    textSize(16);
    text("Score: " + score, 10, 20);

    // Lasers
    for (int i = 0; i < lasers.size(); i++) {
      Laser l = lasers.get(i);
      l.update();
      l.display();

      // Collision
      if (l.hits(x, y, boxSize)) {
        gameOver = true;
      }
    }

  } else {
    // Game Over screen
    textAlign(CENTER, CENTER);
    fill(255, 0, 0);
    textSize(32);
    text("GAME OVER", width/2, height/2);

    textSize(16);
    text("Press any key to restart", width/2, height/2 + 40);

    // Restart
    if (keyPressed) {
      gameOver = false;
      x = 200;
      y = 200;
      score = 0;
    }
  }
}
