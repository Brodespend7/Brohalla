
class Item {
  float x, y;
  float radius = 12;

  Item(float x, float y) {
    this.x = x;
    this.y = y;
  }

  void display() {
    fill(255, 200, 0);
    ellipse(x, y, radius * 2, radius * 2);
  }

PImage itemImg;
int totalItems = 15;

ArrayList<Item> items = new ArrayList<Item>();

void createCoins() {
  items.clear();

  for (int i = 0; i < 10; i++) {
    items.add(new Item(random(20, width - 20),
                       random(60, height - 20)));
  }
}

void displayitems() {
  for (Item i : items) {
    i.display();
  }
}

 // void display() {
    //image(img, x, y, imgWidth, imgHeight);
  //}
//}
}
