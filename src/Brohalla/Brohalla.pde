// Ty Burbidge
Player p1,p2;
PImage bgImage;

void setup() {
  size(displayWidth,displayHeight);
  bgImage = loadImage("Map.png");
  bgImage.resize(width,height); // we can change to differnt size also
  p1 = new Player();
  p2 = new Player();
}

void draw() {
  background(bgImage);
  p1.display();
  p2.display();  
}

  


void keyPressed() {
if (key == 'W' ||key == 'w') {
    p1.move('W');
  }else if (key == 'S' ||key == 's') {
    p1.move('S');
  }else if (key == 'A' ||key == 'a') {
    p1.move('A'); 
  }else if (key == 'D' ||key == 'd') {
    p1.move('D');
  }
}
}
// TODO: ad a pause/start key
