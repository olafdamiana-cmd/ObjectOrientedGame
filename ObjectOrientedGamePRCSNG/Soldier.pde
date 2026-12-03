class Soldier {

  int health;
  int type;
  PVector position;
  PVector velocity;
  PVector acceleration;
  PVector nearestEnemy;
  int moveModx;
  int moveMody;

  Soldier(int mX, int mY, int mType) {
    position = new PVector(mX, mY);
    type = mType;
    if (type == 1) {
      acceleration = new PVector(50, 50);
      health = 6;
    } else if (type == 2) {
      acceleration = new PVector(0, 50);
      health = 2;
    } else if (type == 3) {
      acceleration = new PVector(100, 100);
      health = 3;
      boolean toggleDir = true;
      nearestEnemy = new PVector(1000, 1000);
    }
  }

  void body() {
    rectMode(CORNERS);
    float tX = position.x + (moveModx * animShot);
    float tY = position.y + (moveMody * animShot);
    if ((animShot) == 100) {
      position.set(tX, tY);
    }
    if (type == 1) {
      //draw the body for stone soldier
      fill(180, 180, 216);
      noStroke();
      rect(position.x-30, position.y+10, position.x-10, position.y-10);
      rect(position.x+30, position.y+10, position.x+10, position.y-10);
      fill(252, 238, 76);
      stroke(255, 215, 67);
      ellipse(position.x-6, position.y-45, 8, 9);
      ellipse(position.x+6, position.y-45, 8, 9);
      noStroke();
      fill(155, 155, 170);
      rect(position.x-20, position.y-40-animShot, 20+position.x, 0+position.y-animShot);
      stroke(74, 74, 106);
      arc(position.x+20, position.y-animShot, 40, 80, 3 * PI/2, 2 * PI);
      arc(position.x-20, position.y-animShot, 40, 80, PI, 3 * PI/2);
      arc(position.x, position.y-50, 30, 20, PI, 2*PI);
    } else {
      //placeholders for other types
      fill(type * 50, 250 - type*50, 200);
      ellipse(tX, tY, 50, 50);
    }
  }

  void setType(int mType) {
    type = mType; // 1 is rock, 2 is paper, 3 is scissors
  }
  void locateNearest() {
    //saves the distance to the first enemy in the enemy list
    nearestEnemy = new PVector(enemies[0].position.x, enemies[0].position.y);
    for (int i = 0; i < enemies.length; i++) {
      //tests the distance to every enemy. if closer than previous saved position, replace it
      float distToTest = dist(position.x, position.y, enemies[i].position.x, enemies[i].position.y);
      float distToNearest = dist(position.x, position.y, nearestEnemy.x, nearestEnemy.y);
      if (distToTest < distToNearest) {
        nearestEnemy.set(enemies[i].position.x, enemies[i].position.y);
      }
    }
    line(position.x, position.y, nearestEnemy.x, nearestEnemy.y);
  }

  void movement() {

    if (type > -1     ) {
      if (position.x < nearestEnemy.x) {
        moveModx = 1;
      } else if (position.x > nearestEnemy.x) {
        moveModx = -1;
      } else {
        moveModx = 0;
      }
      if (position.y < nearestEnemy.y) {
        moveMody = 1;
      } else if (position.y > nearestEnemy.y) {
        moveMody = -1;
      } else {
        moveMody = 0;
      }
    }
  }
}
