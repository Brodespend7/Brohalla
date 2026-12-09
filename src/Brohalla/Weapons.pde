class Weapons {
  float x, y;
  float radius = 12;

  Weapons(float x, float y) {
    this.x = x;
    this.y = y;
  }

  void display() {
    fill(255, 200, 0);
    ellipse(x, y, radius * 2, radius * 2);
  }

PImage wpImg;
int totalWeapons = 15;

ArrayList<Weapons> weapon = new ArrayList<Weapons>();

void createWeapons() {
  weapon.clear();

  for (int i = 0; i < 10; i++) {
    weapon.add(new Weapons(random(20, width - 20),
                       random(60, height - 20)));
  }
}

void displayweapons() {
  for (Weapons w : weapon) {
    w.display();
  }
}

 // void display() {
    //image(img, x, y, imgWidth, imgHeight);
  //}
//}
}
