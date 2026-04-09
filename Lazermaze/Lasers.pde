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
  
  //Collision
  boolean hits(float px, float py, float size, ArrayList<Block> blocks) {

  if (vertical) {

    // Check if player is touching laser
    if (px + size > pos - thickness/2 && px < pos + thickness/2) {

      float playerCenterY = py + size/2;

      // Check if any block is between laser path and player
      for (Block b : blocks) {
        if (pos > b.x && pos < b.x + b.w) {

          // If block is between laser and player, player is safe
          if (playerCenterY > b.y && playerCenterY < b.y + b.h) {
            return false;
          }
        }
      }

      return true; // no block → hit
    }

  } else {

    // Horizontal laser
    if (py + size > pos - thickness/2 && py < pos + thickness/2) {

      float playerCenterX = px + size/2;

      for (Block b : blocks) {
        if (pos > b.y && pos < b.y + b.h) {

          if (playerCenterX > b.x && playerCenterX < b.x + b.w) {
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
