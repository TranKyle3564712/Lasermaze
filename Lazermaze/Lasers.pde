class Laser {
  float pos;
  float speed;
  boolean vertical;

  Laser(float pos, float speed, boolean vertical) {
    this.pos = pos;
    this.speed = speed;
    this.vertical = vertical;
  }

  void update() {
    pos += speed;
  
    if (vertical && pos > width) pos = 0;
    if (vertical && pos < 0) pos = 400;
    if (!vertical && pos > height) pos = 0;
    if (!vertical && pos < 0) pos = 400;
  }
  

  void display(ArrayList<Block> blocks) {
    stroke(255, 0, 0);

    if (vertical) {
      float start = 0;

      for (Block b : blocks) {
        if (pos > b.pos.x && pos < b.pos.x + b.w) {
          line(pos, start, pos, b.pos.y);
          start = b.pos.y + b.h;
        }
      }

      line(pos, start, pos, height);

    } else {
      float start = 0;

      for (Block b : blocks) {
        if (pos > b.pos.y && pos < b.pos.y + b.h) {
          line(start, pos, b.pos.x, pos);
          start = b.pos.x + b.w;
        }
      }

      line(start, pos, width, pos);
    }
  }

  // 💥 Collision with block protection
  boolean hits(float px, float py, float size, ArrayList<Block> blocks) {

    if (vertical) {
      if (px + size > pos && px < pos) {

        float playerCenterY = py + size/2;

        for (Block b : blocks) {
          if (pos > b.pos.x && pos < b.pos.x + b.w) {
            if (playerCenterY > b.pos.y && playerCenterY < b.pos.y + b.h) {
              return false;
            }
          }
        }
        return true;
      }

    } else {
      if (py + size > pos && py < pos) {

        float playerCenterX = px + size/2;

        for (Block b : blocks) {
          if (pos > b.pos.y && pos < b.pos.y + b.h) {
            if (playerCenterX > b.pos.x && playerCenterX < b.pos.x + b.w) {
              return false;
            }
          }
        }
        return true;
      }
    }

    return false;
  }
}
