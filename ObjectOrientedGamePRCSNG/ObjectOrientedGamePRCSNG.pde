//code goes here. OBJECT ORIENTED GAME!!!!! WOHOOOO
import org.gicentre.handy.*;
HandyRenderer h;

Soldier[] soldiers = new Soldier[5];
Enemy[] enemies = new Enemy[5];
ArrayList<PVector> soldierAttacks = new ArrayList<PVector>();
ArrayList<PVector> enemyAttacks = new ArrayList<PVector>();
int startGame = 0; // 0 is pregame, 1 is during the game, 2 is game has ended
int placeableSoldiers = 5;
// PVector[] soldierPos = new PVector[5];, <-- no longer needed
int selectedSoldier = 1;
int roundedMouseX;
int roundedMouseY;
int soldierCount = 5;
int enemyCount = 5;

//animShot is frameCount % 100, with extra steps
int animShot = 0;
// animstate 0 is movement, animstate 1 is attacking. Swaps everytime animShot is 100.
int animState = 0;

void setup() {
  size(1000, 600);
  background(255);
  h = new HandyRenderer(this);
  for (int i=0; i<5; i++) {
    soldiers[i] = new Soldier(1000, 1000, selectedSoldier);
    enemies[i] = new Enemy(50*round(((round(random((width/2), width-40))/50))), 50*round(((round(random(90, height-90))/50))), round(random(1, 3)));
    h.setFillGap(3);
    h.setFillWeight(2);
  }
}

void draw() {
  h.setSeed(round(animShot/20));
  background(255);
  drawGrid();
  //placing soldiers
  for (int i=0; i<5; i++) {
    roundedMouseX = 50*round(((mouseX+25)/50));
    roundedMouseY = 50*round(((mouseY+25)/50));
    soldiers[i].body();
    enemies[i].body();
    if (placeableSoldiers >= 1 ) {
      soldiers[placeableSoldiers-1].setType(selectedSoldier);
      soldiers[placeableSoldiers-1].position = new PVector(roundedMouseX, roundedMouseY);
    }
  }
  //soldier and enemy AI, during the fight
  if (startGame == 1 || startGame == 2) {
    if (soldierCount <= 0) {
      startGame = 2;
      textSize(128);
      fill(0, 0, 0);
      text("YOU LOSE :(", width/4, height/2 );
    } else if (enemyCount <= 0) {
      startGame = 2;
      textSize(128);
      fill(0, 0, 0);
      text("YOU WIN :D ", width/4, height/2 );
    }
    animShot = animShot + 1;
    if (animShot > 100) {
      animState = 1 - animState;
      animShot = 0; // animstate 1 = moving, animstate 0 = attacking
    }
  }
  //println(str(animShot) + ", " + str(animState));

  for (int i=0; i<5; i++) {
    println("soldier" + str(i) + " HP: " + str(soldiers[i].health) + " enemy" + str(i) + " HP: " + str(enemies[i].health));
    soldiers[i].locateNearest();
    soldiers[i].movement();
    enemies[i].locateNearest();
    enemies[i].movement();
    if (animShot == 95 && animState == 0) {
      //create attack locations for both sides
      soldiers[i].attack();
      enemies[i].attack();
    } else if (animShot > 95 && animShot < 100 && animState == 0) {
      //create the visuals of attacking
      for (int a = 0; a < enemyAttacks.size(); a++) {
        damageIndicator(enemyAttacks.get(a).x, enemyAttacks.get(a).y, 1);
      }
      for (int a = 0; a < soldierAttacks.size(); a++) {
        damageIndicator(soldierAttacks.get(a).x, soldierAttacks.get(a).y, 0);
      }
    }
  }
  if (animShot == 100) {
    for (int i = 0; i < 5; i++) {
      //check if either side has taken damage from any attacks this turn
      soldiers[i].damage();
      enemies[i].damage();
    }
    //clear the attack lists
    enemyAttacks.clear();
    soldierAttacks.clear();
  }
}


void mousePressed() {
  if (startGame == 0) {
    if (placeableSoldiers >= 1 ) {
      soldiers[placeableSoldiers-1].position = new PVector(roundedMouseX, roundedMouseY);
    }
  }
}
void mouseReleased() {
  if (startGame == 0) {
    if (placeableSoldiers >= 1 ) {
      soldiers[placeableSoldiers-1].position = new PVector(roundedMouseX, roundedMouseY);
    }
    placeableSoldiers = placeableSoldiers - 1;
    if (placeableSoldiers <= 0) {
      startGame = 1;
    }
  } else if (startGame == 2) {
    startGame = 0;
    for (int i=0; i<5; i++) {
      soldiers[i] = new Soldier(1000, 1000, selectedSoldier);
      enemies[i] = new Enemy(50*round(((round(random((width/2), width-40))/50))), 50*round(((round(random(90, height-90))/50))), round(random(1, 3)));
    }
    enemyCount = 5;
    soldierCount = 5;
    animShot = 0;
    animState = 0;
    placeableSoldiers = 5;
  }
}
void keyPressed() {
  selectedSoldier = selectedSoldier + 1;
  if (selectedSoldier == 4) {
    selectedSoldier = 1;
  }
}
void damageIndicator(float xpos, float ypos, int side) {
  if (side == 0) {
    stroke(230,230,240);
    fill(230);
  } else {
    stroke(255,100,100);
    fill(255, 108, 113);
  }
  
  h.triangle(xpos-5, ypos-10, xpos, ypos, xpos-5, ypos+5);
  h.triangle(xpos, ypos, xpos-5, ypos+5, xpos+25, ypos+10);
  stroke(0);
}

void drawGrid(){
  stroke(230);
  for(int i = 0; i < width/50; i++){
    h.line(25+(50*i), 0, 25+(50*i), height);
  }
  for(int i = 0; i < height/50; i++){
    h.line(0, 35+(50*i), width,  35+(50*i));
  }
}
