// Ty Burbidge
Player p1, p2;
PImage bgImage;
PImage stImage;
PImage wpImg;
PImage p1Img, p2Img;
PImage gadgetImg;

char screen = 's';  // start, play, game over, win
int score1 = 0;
int score2 = 0;
int playStartedAt;
int health;

int totalGadgets = 9;
Timer objDist;
int totalWeapons = 15;
ArrayList<Weapons> weapon = new ArrayList<Weapons>();
ArrayList<Gadgets> gadgetList = new ArrayList<Gadgets>();

void setup() {
  size(1000, 1000);
  bgImage = loadImage("Map.png");
  bgImage.resize(width, height);
  stImage = loadImage("startscreen.png");
  stImage.resize(width, height);

  p1Img = loadImage("playerone.png");
  p2Img = loadImage("playertwo.png"); // optional second image
  // gadgetImg = loadImage("gadget.png"); // uncomment when you have a gadget image
  p1 = new Player(100, 300, p1Img, color(244, 55, 77));
  p2 = new Player(800, 300, p2Img, color(55, 150, 244));

  objDist = new Timer(2000);
  objDist.start();

  createWeapons();
  createGadgets();
}

void draw() {
  textSize(20);
  // Roman Worked on the background and screen
  switch (screen) {
  case 's':
    drawStart();
    break;
  case 'p':
    drawPlay();
    break;
  case 'w':
    drawWin();
    break;
  }
}

void drawStart() {
  image(stImage, 0, 0);
}

// Ty Burbidge Worked on Score Panel
void drawPlay() {
  background(200); // Replace with background(bgImage); when ready

  p1.checkWeapons(weapon, 1);
  p2.checkWeapons(weapon, 2);
  p1.checkGadgets(gadgetList, 1);
  p2.checkGadgets(gadgetList, 2);

  if (objDist.isFinished()) {
    if (weapon.size() < totalWeapons) {
      weapon.add(new Weapons(random(20, width - 20), random(60, height - 20)));
    }
    if (gadgetList.size() < totalGadgets) {
      gadgetList.add(new Gadgets(
        int(random(20, width - 40)),
        int(random(60, height - 40)),
        gadgetImg
      ));
    }
    objDist.start();
  }

  displayWeapons();
  displayGadgets();
  p1.display();
  p2.display();
  // checkGameState(); // Uncomment once you write this function

  int elapsed = millis() - playStartedAt;
  int secondsLeft = max(0, ceil((50000 - elapsed) / 1000.0f));

  drawScorePanel();
  fill(0);
  text("Time left: " + secondsLeft, 30, 120);

  if (elapsed >= 50000) {
    screen = 'w';
  }
}

void drawScorePanel() {
  fill(0);
  text("P1 Score: " + score1, 30, 85);
  text("P2 Score: " + score2, 850, 85);
}

void drawWin() {
  background(200);
  fill(0);
  text("You win! P1: " + score1 + " | P2: " + score2, 30, 50);
}

// Draycen worked on Key press for start screen
void keyPressed() {
  if (screen == 's' && (key == 'b' || key == 'B')) {
    score1 = 0;
    score2 = 0;
    playStartedAt = millis(); // Starts the 50-second timer
    createWeapons();
    createGadgets();
    screen = 'p';
  }

  // Player 1 controls (WASD)
  if (key == 'W' || key == 'w') {
    p1.move('W');
  } else if (key == 'S' || key == 's') {
    p1.move('S');
  } else if (key == 'A' || key == 'a') {
    p1.move('A');
  } else if (key == 'D' || key == 'd') {
    p1.move('D');
  }

  // Player 2 controls (Arrow Keys)
  if (keyCode == RIGHT) {
    p2.move('D');
  } else if (keyCode == LEFT) {
    p2.move('A');
  } else if (keyCode == DOWN) {
    p2.move('S');
  } else if (keyCode == UP) {
    p2.move('W');
  }
}

void createWeapons() {
  weapon.clear();
  for (int i = 0; i < totalWeapons; i++) {
    weapon.add(new Weapons(random(20, width - 20), random(60, height - 20)));
  }
}

void createGadgets() {
  gadgetList.clear();
  for (int i = 0; i < totalGadgets; i++) {
    gadgetList.add(new Gadgets(
      int(random(20, width - 40)),
      int(random(60, height - 40)),
      gadgetImg
    ));
  }
}

void displayGadgets() {
  for (Gadgets g : gadgetList) {
    g.display();
  }
}

void displayWeapons() {
  for (Weapons w : weapon) {
    w.display();
  }
}
