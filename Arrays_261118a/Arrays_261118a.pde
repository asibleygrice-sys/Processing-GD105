//Alex Sibley-Grice
//11/18/26
//GD105, Project 10
//Arrays

//Declaration
color[] shapeFills;
PVector[] positions;
float[] rotations;
int howMany = 1000;
float sideLength = 50;

void setup(){
  size(750,750);
  //background(#ffffff);
  
  //Allocation
  shapeFills = new color[howMany];
  positions = new PVector[howMany];
  rotations = new float[howMany];
  
  //Initialization
  for(int index = 0; index < howMany; index++){
    shapeFills[index] = randomColor();
    positions[index] = randomPVector();
    rotations[index] = randomRotation();
  }
}

void draw(){
  for(int index = 0; index < howMany; index++){
      positions[index].add(PVector.random2D());
      rotations[index] += randomRotation();
  }
  
  for(int index = 0; index < howMany; index++){
    drawSquare(positions[index], sideLength, rotations[index], shapeFills[index]);
  }  
}
