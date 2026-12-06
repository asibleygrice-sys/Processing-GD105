class Explosion{
  //Constructor
  Explosion(){
    position = new PVector(width*.5, height*.5);
    velocity = PVector.random2D().mult(random(1,10));
    size = 10;
    ink = #000000;
  }
  
  //Properties
  PVector position;
  PVector velocity;
  float size;
  color ink;
  boolean visable;
  
  //Method
  void update(){
    if(!visable){
      return;
    }   
    
    position.add(velocity);
    size--;
    
    if(size <= 0){
      visable = false;
    }
  }
  
  void display(){
    if(!visable){
      return;
    }
    fill(ink);
    circle(position.x, position.y, size);
  }
  
  void spawn(float posx, float posy){
    visable = true;
    position = new PVector(posx, posy);
    velocity = PVector.random2D().mult(random(1,10));
    size = random(2, 10);
    ink = color(random(200, 255), random(50, 200), 0);
  }
}
