class Player{
  //Constructor
  Player(){
    shapeFill = #87889c;
    position = new PVector(width*.5, height*.5);
    theta = 0;
    targetTheta = 0;
    velocity = new PVector(0, 0);
    health = 5;
  }
  
  //Properties
  color shapeFill;
  PVector position;
  PVector velocity; 
  float theta;
  float targetTheta;
  boolean goingUp;
  boolean goingLeft;
  boolean goingDown;
  boolean goingRight;
  int health;
  
  //Methods
  void update(){    
    //Up and Down movement
    if(goingUp == true){
      velocity.set(velocity.x, -1);
    } else if (goingDown == true){
      velocity.set(velocity.x, 1);
    } else {
      velocity.set(velocity.x, 0);
    }
    //Left and Right movement
    if(goingLeft == true){
      velocity.set(-1, velocity.y);
    } else if (goingRight == true){
      velocity.set(1, velocity.y);
    } else {
      velocity.set(0, velocity.y);
    }
    position.add(velocity.mult(2));
    
    //Rotation
    if(velocity.x == 0 && velocity.y == 0){
      theta = lerp(theta, targetTheta, 0.05);
    } else {
      targetTheta = velocity.heading();
      theta = lerp(theta, targetTheta, 0.05);
    } 
  }
  
  //Player should shoot toward the dragged mouse
  void shoot(){
  }
  
  void display(){
    noStroke();
    fill(shapeFill);
    pushMatrix();
    translate(position.x, position.y);
    rotate(theta);
    triangle(20, 0, -20, -10, -20, +10);
    popMatrix();
  }
}
