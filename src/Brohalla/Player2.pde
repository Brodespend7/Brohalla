// Draycen Worthington

class Player {
  // Member Variable
  int w,h,health;
  color c1;
  PImage p1;
  int x = 100, y = 300;
  ArrayList<Weapons> Weapons = new ArrayList<Weapons>();
  boolean collision(float x1, float y1, float r1,
                  float x2, float y2, float r2) {

  return dist(x1, y1, x2, y2) < r1 + r2;
                  }
void checkitems() {
  float playerCenterX = x + w * 0.5;
  float playerCenterY = y + h * 0.5;
  float playerRadius = w * 0.5;

  for (int i = Weapons.size() - 1; i >= 0; i--) {
    Weapons item = Weapons.get(i);

    if (collision(playerCenterX, playerCenterY, playerRadius,
                  item.x, item.y, item.radius)) {
      Weapons.remove(i);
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
