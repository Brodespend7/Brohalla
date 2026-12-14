// Brodden spendlove
class Gadgets {
  // Member Variables
  int x, y, w, h;
  float radius = 10;
  PImage sprite;

  // Constructor
  Gadgets(int startX, int startY, PImage img) {
    x = startX;
    y = startY;
    w = 20;
    h = 20;
    sprite = img;
  }

  // Member Methods
  void display() {
    if (sprite != null) {
      image(sprite, x, y, w, h);
    } else {
      rect(x, y, w, h);
    }
  }
}
