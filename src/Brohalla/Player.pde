// Draycen Worthington

class Player {
  // Member Variable
  int w,h,health;
  color c1;
  PImage p1;
  PImage p2;
  int x = 100, y = 200;

  // Constructor
Player() {
  x = 50;
  y = 50;
  w = 50;
  h = 50;
  health = 100;
  c1 = color(244,55,77);
  p1 = loadImage("playerone.png");
  p2 = loadImage("playertwo.png");
  }  

  // Member Methods
  
  void display() {
    image(p1, x, y);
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
  
  void fire() {}

}
