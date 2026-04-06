float x = 200;
float y = 200;
float speed = 3;
int boxSize = 400;

void setup(){
  size(400,400);
  frameRate = 60;
}

void draw(){
  background (#FFFFFF);
  noStroke();
  
    if (keyPressed) {
      if (key == 'w' || key == 'W') {
        y -= speed;
      }
    if (key == 's' || key == 'S') {
      y += speed;
    }
    if (key == 'a' || key == 'A') {
      x -= speed;
    }
    if (key == 'd' || key == 'D') {
      x += speed;
    }
    x = constrain(x, 0, width);
    y = constrain(y, 0, height);
  fill (#000000);
  rect(x,y,15,15);
  }

}
