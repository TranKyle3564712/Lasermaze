ArrayList<Laser> lasers;
ArrayList<Block> blocks;

float x = 200;
float y = 200;
float speed = 3;
int playerSize = 15;

boolean gameOver = false;
int score = 0;

void setup() {
  size(400, 400);
  frameRate(60);

  lasers = new ArrayList<Laser>();
  blocks = new ArrayList<Block>();

  resetGame();
}

void draw() {
  background(124);

  if (!gameOver) {

    // Movement
    if (keyPressed) {
      if (key == 'w' || key == 'W') y -= speed;
      if (key == 's' || key == 'S') y += speed;
      if (key == 'a' || key == 'A') x -= speed;
      if (key == 'd' || key == 'D') x += speed;
    }

    x = constrain(x, 0, width - playerSize);
    y = constrain(y, 0, height - playerSize);

    // Player
    fill(0);
    noStroke();
    rect(x, y, playerSize, playerSize);

    // Score
    score++;
    fill(0);
    textSize(16);
    text("Score: " + score, 10, 20);

    // Blocks
    for (Block b : blocks) {
      b.update();
      b.display();
    }

    // Lasers
    for (Laser l : lasers) {
      l.update();
      l.display(blocks);

      if (l.hits(x, y, playerSize, blocks)) {
        gameOver = true;
      }
    }

  } else {
    // Game Over
    textAlign(CENTER, CENTER);
    fill(255, 0, 0);
    textSize(32);
    text("GAME OVER", width/2, height/2);

    textSize(16);
    text("Score: " + score , width/2, height/2 + 24);
    text("Press any key to restart", width/2, height/2 + 40);

    if (keyPressed) {
      gameOver = false;
      resetGame();
    }
  }
}

// Reset everything
void resetGame() {
  x = 200;
  y = 200;
  score = 0;

  lasers.clear();
  blocks.clear();

  // Create lasers
  for (int i = 0; i < 3; i++) {
    lasers.add(new Laser(random(height), random(-2, 2), false));
    lasers.add(new Laser(random(width), random(-2,2), true));
  }

  // Create moving blocks 
  for (int i = 0; i < 3; i++) {
    blocks.add(new Block(random(50, 300), random(50, 300), 60, 40));
  }
}
