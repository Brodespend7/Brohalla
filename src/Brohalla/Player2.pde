// Draycen Worthington

class Player2 {
  // Member Variable
  int w,h,health;
  color c1;
  PImage p2;
  boolean collision(float x1, float y1, float r1,
                  float x2, float y2, float r2) {

  return dist(x1, y1, x2, y2) < r1 + r2;
                  }
  // Constructor
Player() {
  x = 50;
  y = 50;
  w = 50;
  h = 50;
  health = 100;
  c1 = color(244,55,77);
  p2 = loadImage("playertwo.png");
  }  

  // Member Methods
  
  void display() {
    image(p1, x, y);
  }
  void keyPressed() {
if (keyPressed && (keyCode == RIGHT)) {
x -= 10;
} if (keyPressed && (keyCode == LEFT)) {
x += 10;
} if (keyPressed && (keyCode == DOWN)) {
y -= 10;
} if (keyPressed && (keyCode == UP)) {
y += 10;
}
}


    }
  
  void fire() {}
