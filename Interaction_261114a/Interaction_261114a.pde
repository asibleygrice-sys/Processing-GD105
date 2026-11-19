//Alex Sibley-Grice
//11/14/26
//GD105, Project 9
//Key and Mouse

//Global Variable
PVector circlePos;
float circleSize = width*.30;
color circleFill = #000000;
color lineStroke = #000000;
float lineWeight = 5;

void setup(){
  size(750,750);
  background(#ffffff);
  
  circlePos = new PVector(width*.50, height*.50);
}

void draw(){
  drawCircle(circlePos, circleSize, circleFill);
}
