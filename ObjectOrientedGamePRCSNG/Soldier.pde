class Soldier {
  int health;
  int type;
  PVector position;
  PVector velocity;
  PVector acceleration;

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
    }
  }

  void draw() {
    fill(type * 50, 200, 200);
    ellipse(position.x, position.y, 50,50);
  }
}
