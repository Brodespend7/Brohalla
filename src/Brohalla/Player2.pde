// Draycen Worthington

class Player2 {
  // Member Variable
  int w,h,health;
  color c1;
  PImage p2;
  int x2 = 300, y2 = 300;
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
Player2() {
  x2 = 50;
  y2 = 50;
  w = 50;
  h = 50;
  health = 100;
  c1 = color(244,55,77);
  p2 = loadImage("playertwo.png");
  }  

  // Member Methods
  
  void display() {
    image(p2, x2, y2);
  }
  void keyPressed() {
if (keyPressed && (keyCode == RIGHT)) {
x2 -= 10;
} if (keyPressed && (keyCode == LEFT)) {
x2 += 10;
} if (keyPressed && (keyCode == DOWN)) {
y2 -= 10;
} if (keyPressed && (keyCode == UP)) {
y2 += 10;
}
}
    }
