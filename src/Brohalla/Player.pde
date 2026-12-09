// Draycen Worthington

class Player {
  // Member Variable
  int w,h,health;
  color c1;
  PImage p1;
  int x = 100, y = 300;
  boolean collision(float x1, float y1, float r1,
                  float x2, float y2, float r2) {

  return dist(x1, y1, x2, y2) < r1 + r2;
                  }
void checkCoins() {
  for (int i = coins.size() - 1; i >= 0; i--) {
    Coin c = coins.get(i);

    if (collision(mouseX, mouseY, 0,
                  c.x, c.y, c.radius)) {
      coins.remove(i);
      score += 10;
      break;
    }
  }
}
  // Constructor
Player() {
  x = 50;
  y = 50;
  w = 50;
  h = 50;
  health = 100;
  c1 = color(244,55,77);
  p1 = loadImage("playerone.png");
  }  

  // Member Methods
  
  void display() {
    loadImage("playerone.png");
  }
  void move(char dir) {

if (dir == 'w' || dir == 'W') {
y -= 10;
} else if (dir == 's' || dir == 'S') {
y += 10;
} else if (dir == 'a' || dir == 'A') {
x -= 10;
} else if (dir == 'd' || dir == 'D') {
x += 10;
}
    }
  
}
