//Alex Sibley-Grice
//12/4/26
//GD105, Project 12

Turtle[] turtles;
PVector[] origins;
PVector mousePos;
boolean mouseHeld;

void setup(){
  size(750,750);
  background(#ffffff);
  
  //Initialize
  turtles = new Turtle[1024];
  origins = new PVector[turtles.length];
  color ink;
  for(int index = 0; index < turtles.length; index++){
    if(random(1) < .75){
      ink = #000000;
    } else {
      ink = color(random(1, 100), random(1, 100), random(1, 100));
    }  
    origins[index] = new PVector(width*.5, height*.5);
    origins[index].add(PVector.random2D().mult(width*.20));
    turtles[index] = new Turtle(origins[index].x, origins[index].y, ink);
    turtles[index].turn(random(TAU));
  }  
}

void draw(){
  for(int index = 0; index < turtles.length; index++){
    turtles[index].forward();
    
    //rotates turtle based on mouse or noise
    if(mouseHeld == true){
      mousePos = new PVector(mouseX, mouseY);  
      //This isn't the behavior I was planning on. 
      //I wanted it to rotate to face the mouse and move in that direction. 
      //The result was actually cooler than what I initially wanted
      turtles[index].turn(PVector.sub(mousePos, turtles[index].pos).heading());
      //PVector.angleBetween(turtles[index].heading, mousePos));
    } else {
      turtles[index].turn(noise(turtles[index].pos.x, turtles[index].pos.y, 
                                frameCount*.01));
    }                        
  }
}
