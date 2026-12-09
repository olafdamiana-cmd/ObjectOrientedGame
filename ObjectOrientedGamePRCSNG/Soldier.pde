class Soldier {

  int health;
  int type;
  PVector position;
  PVector velocity;
  PVector acceleration;
  PVector nearestEnemy;
  int moveModx;
  int moveMody;
  boolean toggleDir = false;
  float animation;

  Soldier(int mX, int mY, int mType) {
    position = new PVector(mX, mY);
    acceleration = new PVector(50, 50);
    type = mType;
    toggleDir = false;
  }


  void body() {
    if (health > 0 ) {
      if (position.y > 650) {
        position.y = -50;
      } else if (position.y < -50) {
        position.y = 650;
      }
      if (position.x >1050) {
        position.x = -50;
      } else if (position.x < -50) {
        position.x = 1050;
      }

      rectMode(CORNERS);
      float tX = position.x;
      float tY = position.x;
      if (animState == 1) {
        animation = 0;
        tX = position.x + (moveModx * animShot * (acceleration.x * 0.01));
        tY = position.y + (moveMody * animShot * (acceleration.y * 0.01));
        //batch of movement checks that need to be done before drawing in movement state
        //println(str(acceleration.x) + ", " + str(acceleration.y));
        if ((animShot) == 100) {
          position.set(tX, tY);
          if (toggleDir == true) {
            float tempAcceleration = acceleration.x;
            acceleration.x = acceleration.y;
            acceleration.y = tempAcceleration;
          }
        }
      } else if (animState == 0) { //!!!!!!!!!!!!!!!!!!!!! Animation logic goes here!!!!
        tX = position.x;
        tY = position.y;
        if (type == 1) {
          animation = (2 * (10-abs((animShot/10) - 5)))-10 ;
        } else if (type == 2) {
          animation = (animShot / 2);
        } else if (type == 3) {
          animation = ((100-abs(animShot-50))/ (10/3) )-15;
        }
      }
      //println(str(tX) + ", " + str(tY));
      if (type == 1) {
        //draw the body for stone soldier
        fill(180, 180, 216);
        noStroke();
        rect(tX-30, tY+30, tX-10, tY+10);
        rect(tX+30, tY+30, tX+10, tY+10);
        fill(252, 238, 76);
        stroke(255, 215, 67);
        ellipse(tX-6, tY-25, 8, 9);
        ellipse(tX+6, tY-25, 8, 9);
        noStroke();
        fill(155, 155, 170);
        rect(tX-20, tY-20-animation, 20+tX, 20+tY-animation);
        stroke(74, 74, 106);
        arc(tX+20, 20+tY-animation, 40, 80, 3 * PI/2, 2 * PI);
        arc(tX-20, 20+tY-animation, 40, 80, PI, 3 * PI/2);
        arc(tX, tY-30, 30, 20, PI, 2*PI);
      } else if (type == 2) {
        //draw body for paper archer
        fill(250);
        stroke(0);
        quad(tX-10, tY+20, tX, tY-18, tX+10, tY-18, tX+20, tY+20);
        triangle(tX-8, tY+22, tX+2, tY+22, tX-4, tY+35);
        triangle(tX+8, tY+22, tX+18, tY+22, tX+12, tY+35);
        //archers hat
        triangle(tX-2, tY-34, tX+20, tY-20, tX-5, tY-25);
        triangle(tX-10, tY-30, tX+20, tY-20, tX-10, tY-20);
        //paper archers bow
        triangle(tX+40, tY, tX+30-animation/5, tY-40, tX+25-animation/5, tY-30);
        triangle(tX+40, tY, tX+30-animation/5, tY+40, tX+25-animation/5, tY+30);
        line(tX+25-animation/5, tY-30, tX+25-animation, tY);
        line(tX+25-animation/5, tY+30, tX+25-animation, tY);
        if (animShot == 100 && animState == 0) {
          triangle(tX+60, tY-5, tX+60, tY+5, tX+110, tY);
        } else {
          triangle(tX+25-animation, tY-animation/10, tX+25-animation, tY+animation/10, tX+55-animation/5, tY);
        }
      } else if (type == 3) {
        fill(25, 25, 247);
        noStroke();
        ellipse(tX-10, tY-15, 20, 30);
        ellipse(tX+10, tY-15, 20, 30);
        rect(tX-10, tY-15, tX+10, tY);
        fill(245);
        stroke(172, 196, 198);
        quad(tX-10, tY, tX+10, tY, tX+20-animation, tY+40, tX+15-animation, tY+40);
        quad(tX-10, tY, tX+10, tY, tX-15+animation, tY+40, tX-20+animation, tY+40);
        // if (animShot > 97 && animState == 0) {, this WOULD draw slashes around the scissors, but instead the slashes are going to be damage indicators
        //  scissorCut(tX-50,tY-50);
        //  scissorCut(tX+50,tY-50);
        //  scissorCut(tX-50,tY+50);
        //   scissorCut(tX+50,tY+50);
        //}
        fill(252, 238, 76);
        stroke(255, 215, 67);
        quad(tX-15, tY-15, tX-5, tY-10, tX-5, tY-5, tX-15, tY-10);
        quad(tX+15, tY-15, tX+5, tY-10, tX+5, tY-5, tX+15, tY-10);
        stroke(0);
      } else {
        //placeholders in case somehow a 4th type is made(?)
        noStroke();
        fill(type * 50, 250 - type*50, 200);
        ellipse(tX, tY, 50, 50);
      }
    }
  }




  void setType(int mType) {
    type = mType; //1 is rock, 2 is paper, 3 is scissors
    if (type == 1) {
      acceleration.set(50, 50);
      health = 6;
      toggleDir = false;
    } else if (type == 2) {
      acceleration.set(0, 50);
      health = 2;
      toggleDir = false;
    } else if (type == 3) {
      acceleration.set(100, 50);
      health = 3;
      toggleDir = true;
    }
  }


  void locateNearest() {
    if (health > 0) {
      //saves the distance to the first enemy in the enemy list
      nearestEnemy = new PVector(enemies[0].position.x, enemies[0].position.y);
      for (int i = 0; i < enemies.length; i++) {
        //tests the distance to every enemy. if closer than previous saved position, replace it
        float distToTest = dist(position.x, position.y, enemies[i].position.x, enemies[i].position.y);
        float distToNearest = dist(position.x, position.y, nearestEnemy.x, nearestEnemy.y);
        if (type == 2) {
          //only check the vertical distance for archers
          distToTest = abs(position.y - enemies[i].position.y);
          distToNearest = abs(position.y - nearestEnemy.y);
        }
        if (distToTest < distToNearest) {
          nearestEnemy.set(enemies[i].position.x, enemies[i].position.y);
        }
      }
      if (startGame == 0) {
        stroke(0,250,0);
        line(position.x, position.y, nearestEnemy.x, nearestEnemy.y); // this is for visualising pathfinding, if needed
      }
    }
  }


  void movement() {
    if (health > 0 ) {
      //movement checks that happen after moving, to determine which way to move next
      if (position.x < nearestEnemy.x) {
        moveModx = 1;
      } else if (position.x > nearestEnemy.x) {
        moveModx = -1;
      } else {
        if (type!= 3) {
          moveModx = 0;
        }
      }
      if (position.y < nearestEnemy.y) {
        moveMody = 1;
      } else if (position.y > nearestEnemy.y) {
        moveMody = -1;
      } else {
        if (type != 3 || dist(position.x, position.y, nearestEnemy.x, nearestEnemy.y) < 101  ) {
          moveMody = 0;
        }
      }
      if (type == 2 && (dist(position.x, position.y, nearestEnemy.x, nearestEnemy.y) < 90)) {
        moveMody = moveMody * -1;
      }
      if (type == 1 && (dist(position.x, position.y, nearestEnemy.x, nearestEnemy.y) < 90)) {
        moveMody = 0;
        moveModx = 0;
      }
    }
  }


  void attack() {
    if (health > 0) {
      if (type == 1) {
        soldierAttacks.add(new PVector(position.x, position.y+50));
        soldierAttacks.add(new PVector(position.x+50, position.y+50));
        soldierAttacks.add(new PVector(position.x+50, position.y));
        soldierAttacks.add(new PVector(position.x+50, position.y-50));
        soldierAttacks.add(new PVector(position.x, position.y-50));
        soldierAttacks.add(new PVector(position.x-50, position.y-50));
        soldierAttacks.add(new PVector(position.x-50, position.y));
        soldierAttacks.add(new PVector(position.x-50, position.y+50));
        soldierAttacks.add(new PVector(position.x, position.y));
      } else if (type == 2) {
        soldierAttacks.add(new PVector(position.x+50, position.y));
        soldierAttacks.add(new PVector(position.x+100, position.y));
        soldierAttacks.add(new PVector(position.x+150, position.y));
        soldierAttacks.add(new PVector(position.x+200, position.y));
        soldierAttacks.add(new PVector(position.x+250, position.y));
        soldierAttacks.add(new PVector(position.x+300, position.y));
        soldierAttacks.add(new PVector(position.x+350, position.y));
      } else if (type == 3) {
        soldierAttacks.add(new PVector(position.x+50, position.y+50));
        soldierAttacks.add(new PVector(position.x-50, position.y+50));
        soldierAttacks.add(new PVector(position.x+50, position.y-50));
        soldierAttacks.add(new PVector(position.x-50, position.y-50));
      }
    }
  }
  void damage() {
    for (int i = 0; i < enemyAttacks.size(); i++) {
      if (position.x == enemyAttacks.get(i).x && position.y == enemyAttacks.get(i).y) {
        health = health - 1;
        if (health == 0) {
          soldierCount = soldierCount - 1;
          position.set(10000, 10000);
        }
      }
    }
  }
}
