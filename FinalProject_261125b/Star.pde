class Star{
  //Constructor
  Star(){
    position = new PVector(random(width), random(height));
    diameter = random(5);
    fill = #ffffff; 
  }
  
  //Properties
  PVector position;
  float diameter;
  color fill;
  
  //Methods
  void display(){
    fill(fill);
    circle(position.x, position.y, diameter);
  }
}
