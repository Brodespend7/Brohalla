// Draycen Worthington
class Player2 {
  // Member Variables
  int x2, y2;
  int w, h, health;
  float radius = 25;
  color c1;
  PImage p2;

  // Constructor
  Player2(int startX, int startY, PImage img, color fallbackColor) {
    x2 = startX;
    y2 = startY;
    w = 200;
    h = 200;
    health = 100;
    p2 = img;
    c1 = fallbackColor;
  }

  // Member Methods
  boolean collision(float x1, float y1, float r1,
                    float x2, float y2, float r2) {
    return dist(x1, y1, x2, y2) < r1 + r2;
  }

  void checkWeapons(ArrayList<Weapons> weapons) {
    float playerCenterX = x2 + w * 0.5;
    float playerCenterY = y2 + h * 0.5;

    for (int i = weapons.size() - 1; i >= 0; i--) {
      Weapons item = weapons.get(i);
      if (collision(playerCenterX, playerCenterY, radius,
                    item.x, item.y, item.radius)) {
        weapons.remove(i);
        score2 += 10;
        break;
      }
    }
  }

  void checkGadgets(ArrayList<Gadgets> gadgets) {
    float playerCenterX = x2 + w * 0.5;
    float playerCenterY = y2 + h * 0.5;

    for (int i = gadgets.size() - 1; i >= 0; i--) {
      Gadgets g = gadgets.get(i);
      if (collision(playerCenterX, playerCenterY, radius,
                    g.x + g.w * 0.5, g.y + g.h * 0.5, g.radius)) {
        gadgets.remove(i);
        score2 += 15;
        break;
      }
    }
  }

  void display() {
    if (p2 != null) {
      image(p2, x2, y2, w, h);
    } else {
      fill(c1);
      rect(x2, y2, w, h);
    }
  }

  void move(char dir) {
    int speed = 10;
    if (dir == 'w' || dir == 'W') {
      y2 -= speed;
    } else if (dir == 's' || dir == 'S') {
      y2 += speed;
    } else if (dir == 'a' || dir == 'A') {
      x2 -= speed;
    } else if (dir == 'd' || dir == 'D') {
      x2 += speed;
    }

    x2 = constrain(x2, 0, width - w);
    y2 = constrain(y2, 0, height - h);
  }
}
