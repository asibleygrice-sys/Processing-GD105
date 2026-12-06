class Explosion{
  //Constructor
  Explosion(){
    position = new PVector(width*.5, height*.5);
    velocity = PVector.random2D().mult(random(1,10));
    size = 80;
    theta = 0;
    textFill = #000000;
    message = "BOOM";
  }
  
  //Properties
  PVector position;
  PVector velocity;
  float size;
  float theta;
  color textFill;
  String message;
  boolean visable;
  
  //Method
  void update(){
    if(!visable){
      return;
    }   
    
    theta += TAU/50;
    theta %= TAU;
    
    position.add(velocity);
    
    if(size <= 0){
      visable = false;
    }
  }
  
  void display(){
    if(!visable){
      return;
    }
    fill(textFill);
    textSize(size);
    
    pushMatrix();
    translate(position.x, position.y);
    rotate(theta);
    text(message, 0, 0);
    popMatrix();
  }
  
  void spawn(){
    visable = true;
    position = new PVector(mouseX, mouseY);
    velocity = PVector.random2D().mult(random(1,10));
    size = random(40, 80);
    theta = random(TAU);
    textFill = color(random(200, 255), random(50, 200), 0);
  }
}
