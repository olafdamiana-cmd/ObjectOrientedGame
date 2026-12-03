//code goes here. OBJECT ORIENTED GAME!!!!! WOHOOOO
Soldier[] soldiers = new Soldier[5];
Enemy[] enemies = new Enemy[5];
boolean startGame = false;
int placeableSoldiers = 5;
// PVector[] soldierPos = new PVector[5];, <-- no longer needed
int selectedSoldier = 1;
int roundedMouseX;
int roundedMouseY;

//animShot is frameCount % 100, with extra steps
int animShot = 0;
// animstate 0 is movement, animstate 1 is attacking. Swaps everytime animShot is 100.
int animState = 0;

void setup() {
  size(1000, 600);
  background(250);
  for (int i=0; i<5; i++) {
    soldiers[i] = new Soldier(1000, 1000, selectedSoldier);
    enemies[i] = new Enemy(50*round(((round(random((width/2), width-40))/50))), 50*round(((round(random(90, height-90))/50))), round(random(1, 3)));
  }
}

void draw() {
  background(250);
  for (int i=0; i<5; i++) {
    roundedMouseX = 50*round(((mouseX+25)/50));
    roundedMouseY = 50*round(((mouseY+25)/50));
    soldiers[i].body();
    if (placeableSoldiers >= 1 ) {
      soldiers[placeableSoldiers-1].setType(selectedSoldier);
      soldiers[placeableSoldiers-1].position = new PVector(roundedMouseX, roundedMouseY);
    }
  }
  if (placeableSoldiers <= 0) {
    animShot = animShot + 1;
    if (animShot == 100) {
      animState = 1 - animState;
      animShot = 0;
    }
  }
  println(str(animShot) + ", " + str(animState));

  for (int i=0; i<5; i++) {
    //println(enemies[i].position);
    enemies[i].body();
  }
  findNearestEnemies();
}


void mousePressed() {
  if (startGame == false) {
    if (placeableSoldiers >= 1 ) {
      soldiers[placeableSoldiers-1].position = new PVector(roundedMouseX, roundedMouseY);
    }
  }
}
void mouseReleased() {
  if (startGame == false) {
    if (placeableSoldiers >= 1 ) {
      soldiers[placeableSoldiers-1].position = new PVector(roundedMouseX, roundedMouseY);
    }
    placeableSoldiers = placeableSoldiers - 1;
    if (placeableSoldiers < 0) {
      startGame = true;
    }
  }
}
void keyPressed() {
  selectedSoldier = selectedSoldier + 1;
  if (selectedSoldier == 4) {
    selectedSoldier = 1;
  }
}
void findNearestEnemies() {
  for (int i=0; i<5; i++) {
    soldiers[i].locateNearest();
  }
}
