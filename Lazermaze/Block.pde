class Block {
  PVector pos;
  PVector vel;
  float w, h;

  Block(float x, float y, float w, float h) {
    pos = new PVector(x, y);
    this.w = w;
    this.h = h;

    vel = new PVector(random(-2, 2), random(-2, 2));
  }

  void update() {
    pos.add(vel);

    // Bounce
    if (pos.x < 0 || pos.x + w > width) {
      vel.x *= -1;
    }
    if (pos.y < 0 || pos.y + h > height) {
      vel.y *= -1;
    }
  }

  void display() {
    fill(30,232,0, 124);
    rect(pos.x, pos.y, w, h);
  }
}
