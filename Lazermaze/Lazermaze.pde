ArrayList<Laser> lasers;
ArrayList<Block> blocks;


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
  blocks = new ArrayList<Block>();

  // Create lasers (mix of horizontal + vertical)
  for (int i = 0; i < 3; i++) {
    lasers.add(new Laser(random(height), random(1, 2), false)); // horizontal
    lasers.add(new Laser(random(width), random(1, 2), true));  // vertical
  }
  
  //Blocks Randomized
  for (int i = 0; i < 3; i++) {
    blocks.add(new Block(random(50, 300), random(50, 300), 60, 40));
  }
}

void draw() {
  background(#7C7C7C);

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
    text("Score: " + score, 20, 20);
    
    // Draw blocks
    for (Block b : blocks) {
      b.update();  
      b.display();  
    }

    // Lasers
    for (int i = 0; i < lasers.size(); i++) {
      Laser l = lasers.get(i);
      l.update();
      l.display();

      // Collision
      if (l.hits(x, y, boxSize, blocks)) {
        gameOver = true;
      }
    }

  } else {
    // Game Over screen
    fill(255, 0, 0);
    textAlign(CENTER, CENTER);
    textSize(32);
    text("GAME OVER", width/2, height/2);

    textSize(16);
    text("Score: " + score, width/2, height/2 + 25);
    text("Press any key to restart", width/2, height/2 + 40);

    // Restart
    if (keyPressed) {
      gameOver = false;
      resetGame();
    }
  }
}

void resetGame() {
  // Reset player
  x = 200;
  y = 200;
  score = 0;

  // Clear old objects
  lasers.clear();
  blocks.clear();

  // Recreate lasers
  for (int i = 0; i < 3; i++) {
    lasers.add(new Laser(random(height), random(1, 2), false)); 
    lasers.add(new Laser(random(width), random(1, 2), true));
  }

  // Recreate blocks
  for (int i = 0; i < 3; i++) {
    blocks.add(new Block(random(50, 300), random(50, 300), 60, 40));
  }
}
