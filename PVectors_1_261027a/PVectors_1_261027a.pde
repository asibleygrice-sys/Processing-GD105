//Alex Sibley-Grice
//10/28/26
//GD105, Project 7
//Design for the name ALEX

//Global Scope Variables
PFont AmericanTypewriter;
PVector positionForA;
PVector positionForL;
PVector positionForE;
PVector positionForX;
String letterA = "A";
String letterL = "L";
String letterE = "E";
String letterX = "X";
color colorForA = #000000;
color colorForL = #000000;
color colorForE = #000000;
color colorForX = #000000;

void setup(){
  //Canvas
  size(750,750);
  background(#FFFFFF);
  noStroke();
  
  //Text details
  AmericanTypewriter = loadFont("AmericanTypewriter-80.vlw");
  textFont(AmericanTypewriter);
  textAlign(CENTER,CENTER);
  textSize(80);
  positionForA = new PVector(width*.35, height*.50);
  positionForL = new PVector(width*.45, height*.50);
  positionForE = new PVector(width*.55, height*.50);
  positionForX = new PVector(width*.65, height*.50);
}

void draw(){  
  int opacity = 200;
  int positionMult = 100;
  //Print Frame Count in lower left corner
  fill(#FFFFFF);
  square(0, height*.80, width*.20);
  fill(#000000);
  textSize(80);
  text(frameCount, width*.10, height*.90);
  
  //Changing color of letter A accoring to a sin wave and framecount
  if(frameCount <= 12){
    colorForA = color(map(sin(frameCount*1), -1, 1, 1, 255), 0, 0);
  } else {
    colorForA = color(map(sin(-frameCount*1), -1, 1, 1, 255), 0, 0);
  }  
  fill(colorForA, opacity); 
  //Constrained noisy movement for letter A that doesn't cover framecount display
  do{
    text(letterA, positionForA.x % width, positionForA.y % height);
    positionForA.add(PVector.random2D().mult(positionMult));
  }while(positionForA.x < width*.20 && positionForA.y > height*.80);
  
  //Changing color of letter L accoring to a sin wave and framecount
  if(frameCount <= 12){
    colorForL = color(0, map(sin(frameCount*1), -1, 1, 1, 255), 0);
  } else {
    colorForL = color(0, map(sin(-frameCount*1), -1, 1, 1, 255), 0);
  }  
  fill(colorForL, opacity); 
  //Constrained noisy movement for letter L
  do{
    text(letterL, positionForL.x % width, positionForL.y % height);
    positionForL.add(PVector.random2D().mult(positionMult));
  }while(positionForL.x < width*.20 && positionForL.y > height*.80);
  
  //Changing color of letter E accoring to a sin wave and framecount
  if(frameCount <= 12){
    colorForE = color(0, 0, map(sin(frameCount*1), -1, 1, 1, 255));
  } else {
    colorForE = color(0, 0, map(sin(-frameCount*1), -1, 1, 1, 255));
  }  
  fill(colorForE, opacity); 
  //Constrained noisy movement for letter E
  do{
    text(letterE, positionForE.x % width, positionForE.y % height);
    positionForE.add(PVector.random2D().mult(positionMult));
  }while(positionForE.x < width*.20 && positionForE.y > height*.80);
  
  //Changing color of letter X accoring to a sin wave and framecount
  if(frameCount <= 12){
    colorForX = color(map(sin(frameCount*1), -1, 1, 1, 255));
  } else {
    colorForX = color(map(sin(-frameCount*1), -1, 1, 1, 255));
  }  
  fill(colorForX, opacity); 
  //Constrained noisy movement for letter X
  do{
    text(letterX, positionForX.x % width, positionForX.y % height);
    positionForX.add(PVector.random2D().mult(positionMult));
  }while(positionForX.x < width*.20 && positionForX.y > height*.80);
  
  //Save first 24 frames and pause animation after they finish
  if(frameCount < 25){
    saveFrame("frames/output_####.png");
  }else{
    noLoop();
  }
}  
