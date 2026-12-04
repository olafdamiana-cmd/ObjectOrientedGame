//code goes here. OBJECT ORIENTED GAME!!!!! WOHOOOO
Soldier[] soldiers = new Soldier[5];
boolean startGame = false;
int placeableSoldiers = 5;
PVector[] soldierPos = new PVector[5];
int selectedSoldier = 1;
int roundedMouseX;
int roundedMouseY;

void setup() {
  size(600, 400);
  background(250);
  for (int i=0; i<5; i++) {
    soldiers[i] = new Soldier(1000, 1000, selectedSoldier);
  }
}

void draw() {
  background(250);
  for (int i=0; i<5; i++) {
    println(soldiers[i].position);
    roundedMouseX = 50*round(((mouseX+25)/50));
    roundedMouseY = 50*round(((mouseY+25)/50));
    soldiers[i].body();
    if (placeableSoldiers >= 1 ) {
      soldiers[placeableSoldiers-1].setType(selectedSoldier);
      soldiers[placeableSoldiers-1].position = new PVector(roundedMouseX, roundedMouseY);
    }
  }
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
