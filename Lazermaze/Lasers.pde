class Laser {
  float pos;
  float speed;
  float thickness = 4;
  boolean vertical;

  Laser(float pos, float speed, boolean vertical) {
    this.pos = pos;
    this.speed = speed;
    this.vertical = vertical;
  }

  void update() {
    pos += speed;

    if (vertical && pos > width) pos = 0;
    if (!vertical && pos > height) pos = 0;
  }

  void display() {
    stroke(255, 0, 0);
    strokeWeight(thickness);

    if (vertical) {
      line(pos, 0, pos, height);
    } else {
      line(0, pos, width, pos);
    }
  }
}
