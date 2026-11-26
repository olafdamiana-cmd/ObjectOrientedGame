//code goes here. OBJECT ORIENTED GAME!!!!! WOHOOOO
Soldier[] soldiers = new Soldier[5];
boolean startGame = false;
int placeableSoldiers = 5;
PVector[] soldierPos = new PVector[5];

void setup() {
  size(600, 400);
  background(250);
  for (int i=0; i<5; i++) {
    soldiers[i] = new Soldier(mouseX,mouseY,1);
  }
}

void draw() {
  for (int i=0; i<5; i++) {
    println(soldiers[i].position);
  }
}
