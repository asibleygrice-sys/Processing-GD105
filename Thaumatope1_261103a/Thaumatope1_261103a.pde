//Alex Sibley-Grice
//11/7/26
//GD105, Project 8
//Design for lightning

//Global Scope Variables
PImage teslaCoil;
PImage yellowLightning;
PImage blueLightning;
PVector startPosition;

void setup(){
  size(750,750);
  background(#747880);
  imageMode(CENTER);
  
  //Initialization
  teslaCoil = loadImage("teslaCoil.png");
  yellowLightning = loadImage("yellowLightning.png");
  blueLightning = loadImage("blueLightning.png");
  startPosition = new PVector(0, 0);
  
  frameRate(1);
}

void draw(){
  background(#747880);  
  
  //placing tesla coils along the bottom of the page
  startPosition = new PVector(width*.10, height*.84);
  tile(teslaCoil, .5, 0, startPosition, width*.20, 5);
  
  //placing yellow lightning when frame count is even
  if(frameCount % 2 == 0){
    startPosition.add(0, -height*.30);
    tile(yellowLightning, 1, .32, startPosition, width*.40, 3);
  }
  
  //placing tesla coils along the top of the page
  startPosition = new PVector(width*.10, height*.16);
  tile(teslaCoil, .5, .5, startPosition, width*.20, 5);
  
  //placing blue lightning when frame count is odd
  if(frameCount % 2 != 0){
    startPosition.add(width*.25, height*.38);
    tile(blueLightning, 0.5, -.02, startPosition, width*.40, 2);
  }
  
  //Save first 2 frames and pause animation after they finish
  if(frameCount < 3){
    saveFrame("frames/output_####.png");
  }
}

void tile(PImage name, float scale, float rotate, PVector anchor, float offset, int amount){
  int count = 0;
  do{
    translate(anchor.x+offset*count, anchor.y);
    rotate(TAU*rotate);
    image(name, 0, 0, name.width*scale, name.height*scale);
    resetMatrix();
    count++;
  } while (count < amount);
}
