class Meteor{
  //Constructor
  Meteor(){
    position = new PVector(width*.5, height*.5);
    heading = new PVector(1,0);
    size = 30;
    ink = #593C39;
  }
  
  //Properties
  PVector position;
  PVector heading;
  float size;
  color ink;
  boolean visable;
  
  //Methods
  void update(){
    if(!visable){
      return;
    }   
    
    heading.rotate(PVector.angleBetween(heading, player.position));
    position.add(heading);
  }
  
  void display(){
    if(!visable){
      return;
    }
    fill(ink);
    circle(position.x, position.y, size);
  }
  
  void spawn(){
    position.add(PVector.random2D().mult(width*.40));
    visable = true;
  }
}
  
