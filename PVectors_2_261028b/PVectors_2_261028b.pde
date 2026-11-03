//Alex Sibley-Grice
//10/30/26
//GD105, Project 7
//Design for the name Whirlpool

//Global Scope Variables
PFont AkayaTelivigala;
PVector positionForLetters;
String letterW = "W";
String letterH = "H";
String letterI = "I";
String letterR = "R";
String letterL = "L";
color colorForText = #000000;

void setup(){
  size(750,750);
  background(#FFFFFF);
  noStroke();

  //text details
  AkayaTelivigala = loadFont("AkayaTelivigala-Regular-128.vlw");
  textFont(AkayaTelivigala);
  textAlign(CENTER,CENTER);
  textSize(128);
  positionForLetters = new PVector(0, height*-.45);
}

void draw(){
  int textSize = 128;
  //background(#FFFFFF);
  translate(width*.50, height*.50);
  
  //Spiralling motion and color change for the letters 
  //based on proxity to the center
  if(positionForLetters.y <= height*-.40){
    colorForText = #3295a8;
    textSize = textSize - frameCount;
    rotate(frameCount*TAU/32);
    positionForLetters.add(0, frameCount);
  } else if (positionForLetters.y <= height*-.30){
    colorForText = #207080;
    textSize = textSize - 2*frameCount;
    rotate(1.2*frameCount*TAU/32);
    positionForLetters.add(0, 1.2*frameCount);
  } else if (positionForLetters.y <= height*-.20){
    colorForText = #104752;
    textSize = textSize - 3*frameCount;
    rotate(1.8*frameCount*TAU/32);
    positionForLetters.add(0, 1.8*frameCount);
  } else {
    colorForText = #062e36;
    textSize = textSize - 4*frameCount;
    rotate(2.4*frameCount*TAU/32);
    positionForLetters.add(0, 2.4*frameCount);
  }   
  
  //Placing text with a rotational offset between each letter
  fill(colorForText);
  textSize(textSize);
  text(letterL, positionForLetters.x, constrain(positionForLetters.y, 
       height*-.50, 0));  
  rotate(-TAU/5);
  text(letterR, positionForLetters.x, constrain(positionForLetters.y, 
       height*-.50, 0)); 
  rotate(-TAU/5);
  text(letterI, positionForLetters.x, constrain(positionForLetters.y, 
       height*-.50, 0));
  rotate(-TAU/5);
  text(letterH, positionForLetters.x, constrain(positionForLetters.y, 
       height*-.50, 0));
  rotate(-TAU/5);
  text(letterW, positionForLetters.x, constrain(positionForLetters.y, 
       height*-.50, 0)); 
  
  //Print Frame Count in lower left corner
  resetMatrix();
  fill(#FFFFFF);
  square(0, height*.80, width*.20);
  fill(#000000);
  textSize(80);
  text(frameCount, width*.10, height*.90);
  
  //Save first 24 frames and pause animation after they finish
  if(frameCount < 25){
    saveFrame("frames/output_####.png");
  }else{
    noLoop();
  }
}
