
class Weapons {
  float x, y;
  float radius = 12;

  Weapon(float x, float y) {
    this.x = x;
    this.y = y;
  }

  void display() {
    fill(255, 200, 0);
    ellipse(x, y, radius * 2, radius * 2);
  }

PImage wpImg;
int totalWeapons = 15;

ArrayList<Weapon> weapons = new ArrayList<Weapon>();

void createWeapons() {
  Weapons.clear();

  for (int i = 0; i < 10; i++) {
    weapons.add(new Weapon(random(20, width - 20),
                       random(60, height - 20)));
  }
}

void displayweapons() {
  for (Weapon w : weapons) {
    w.display();
  }
}

 // void display() {
    //image(img, x, y, imgWidth, imgHeight);
  //}
//}
}
