// Ty Burbidge
Player p1,p2;
PImage bgImage;
PImage stImage;
char screen = 's';  // start, play, game over, win
int score = 0;
int playStartedAt;
int x2 = 300, y2 = 300;
int x = 100, y = 300;
int w,h,health;
Timer objDist;

void setup() {
  size(1000, 1000);
  bgImage = loadImage("Map.png");
  bgImage.resize(width,height); // we can change to differnt size also
  stImage = loadImage("startscreen.png");
  stImage.resize(width,height); // we can change to differnt size also
  p1 = new Player();
  p2 = new Player();
  objDist = new Timer(2000);
  objDist.start();
}

void draw() {
  //background(bgImage);

  textSize(20);
  //Roman Worked on the background and screen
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
  image(stImage,x,y,w,h);
}
// Ty Burbidge Worked on Score Panel
void drawPlay() {
  distributeWepons();
  displayWepons();
  drawScorePanel();
  checkGameState();
  if(objDist.isFinished()) {
    // add object
    // restart timer
    objDist.start();
  }
  background(200);
  p1.display();
  p2.display();
  //background(bgImage);
  int elapsed = millis() - playStartedAt;
  int secondsLeft = max(0, ceil((50000 - elapsed) / 1000.0f));

  drawScorePanel();
  text("Time left: " + secondsLeft, 30, 120);

  if (elapsed >= 50000) {
    screen = 'w';
  }
}

void drawScorePanel() {

  text("P1 Score: " + score, 30, 85);
  text("P2 Score: " + score, 920, 85);
}

void drawWin() {
  
  text("You win! Final score: " + score, 30, 50);
}
//Draycen worked on Key press for start screen
void keyPressed() {
  if (screen == 's' && key == 'b') {
    score = 0;
    screen = 'p';
  }
  if (key == 'W' ||key == 'w') {
    p1.move('W');
  } else if (key == 'S' ||key == 's') {
    p1.move('S');
  } else if (key == 'A' ||key == 'a') {
    p1.move('A');
  } else if (key == 'D' ||key == 'd') {
    p1.move('D');
  }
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
// TODO: ad a pause/start key
void distributeWepons(){}
void displayWepons(){}
void   checkGameState(){}
