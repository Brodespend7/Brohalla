// Draycen Worthington
class Player {
  // Member Variables
  int x, y;
  int w, h, health;
  float radius = 25;
  color c1;
  PImage sprite;

  // Constructor
  Player(int startX, int startY, PImage img, color fallbackColor) {
    x = startX;
    y = startY;
    w = 200;
    h = 200;
    health = 100;
    sprite = img;
    c1 = fallbackColor;
  }

  // Member Methods
  boolean collision(float x1, float y1, float r1,
                    float x2, float y2, float r2) {
    return dist(x1, y1, x2, y2) < r1 + r2;
  }

  void checkWeapons(ArrayList<Weapons> weapons, int playerNum) {
    for (int i = weapons.size() - 1; i >= 0; i--) {
      Weapons wp = weapons.get(i);
      if (collision(x + w / 2.0, y + h / 2.0, radius, wp.x, wp.y, wp.radius)) {
        weapons.remove(i);
        if (playerNum == 1) {
          score1 += 10;
        } else if (playerNum == 2) {
          score2 += 10;
        }
        break;
      }
    }
  }

  void checkGadgets(ArrayList<Gadgets> gadgets, int playerNum) {
    for (int i = gadgets.size() - 1; i >= 0; i--) {
      Gadgets g = gadgets.get(i);
      if (collision(x + w / 2.0, y + h / 2.0, radius, g.x + g.w / 2.0, g.y + g.h / 2.0, g.radius)) {
        gadgets.remove(i);
        if (playerNum == 1) {
          score1 += 15;
        } else if (playerNum == 2) {
          score2 += 15;
        }
        break;
      }
    }
  }

  void display() {
    if (sprite != null) {
      image(sprite, x, y, w, h);
    } else {
      fill(c1);
      rect(x, y, w, h);
    }
  }

  void move(char dir) {
    int speed = 10;
    if (dir == 'w' || dir == 'W') {
      y -= speed;
    } else if (dir == 's' || dir == 'S') {
      y += speed;
    } else if (dir == 'a' || dir == 'A') {
      x -= speed;
    } else if (dir == 'd' || dir == 'D') {
      x += speed;
    }

    x = constrain(x, 0, width - w);
    y = constrain(y, 0, height - h);
  }
}
