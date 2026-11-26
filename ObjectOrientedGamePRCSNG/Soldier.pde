Soldier(){
  
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  class Soldier(int mX, int mY, int type){
    position = new PVector(mX,mY);
    if (type == 1){
      acceleration = new PVector(50,50);
    } else if (type == 2){
      acceleration = new PVector(0,50);
    } else if (type == 3){
      acceleration = new PVector(100,100);
      boolean toggleDir = true;
    }
    
    
  }
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
}
