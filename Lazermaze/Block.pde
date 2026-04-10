class Block {
  PVector pos;
  PVector vel;
  float w, h;

  Block(float x, float y, float w, float h) {
    pos = new PVector(x, y);
    this.w = w;
    this.h = h;

    // random movement
    vel = new PVector(random(-1, 1), random(-1, 1));
  }

  void update() {
    pos.add(vel);

    // Bounce off walls
    if (pos.x < 0 || pos.x + w > width) {
      vel.x *= -1;
    }
    if (pos.y < 0 || pos.y + h > height) {
      vel.y *= -1;
    }
   
  }

  void display() {
    fill(#1EE800, 124);
    rect(pos.x, pos.y, w, h);
  }
}
