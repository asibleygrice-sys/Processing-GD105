class Turtle{
  //Constructor
  Turtle(float x, float y, color c){
    pos = new PVector(x, y);
    heading = new PVector(1, 0);
    col = c;
    speed = 1;
  }
  
  //Properties
  PVector pos;
  PVector heading;
  color col;
  float speed;
  boolean speedingUp;
  boolean slowingDown;
  
  //Methods
  void turn(float turnAmt){
    heading.rotate(turnAmt);
  }
  
  void forward(){
    //speed
    if(speedingUp == true){
      speed++;
    }
    if(slowingDown == true){
      speed--;
    }
    speed = constrain(speed, 1, 10);
    
    PVector oldPos = pos.copy();
    pos.add(PVector.mult(heading, speed));
    stroke(col);
    line(oldPos.x, oldPos.y, pos.x, pos.y);
  }
  
  void teleport(float x, float y){
    pos.set(x, y); 
  }
}
