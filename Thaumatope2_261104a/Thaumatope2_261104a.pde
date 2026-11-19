//Alex Sibley-Grice
//11/7/26
//GD105, Project 8
//Design for Eyes

//Global Scope Variables
PImage openEye;
PImage closedEye;
PImage redEye;
PImage greenEye;
PImage purpleEye;
PImage blueEye;
PVector eyeAnchor;

void setup(){
  size(750,750);
  background(#FFFFFF);
  imageMode(CENTER);
  
  //Initialization
  redEye = loadImage("glowingRedEye.png");
  greenEye = loadImage("glowingGreenEye.png");
  purpleEye = loadImage("glowingPurpleEye.png");
  blueEye = loadImage("glowingBlueEye.png");  
  openEye = loadImage("glowingRedEye.png");
  closedEye = loadImage("closedEye.png");
  eyeAnchor = new PVector(0,0);
  
  frameRate(1);
}

void draw(){    
  background(#FFFFFF);
  translate(width*.50, height*.50);
  
  //placing the eyes and switching between open and closed if the frame count is even or odd
  eyeAnchor = new PVector(0,0);  
  if(frameCount%2 == 0){
    imagePlace(redEye, eyeAnchor, 0, .5);
    eyeAnchor.add(0, height*.35);

    for(int eyeCount = 0; eyeCount < 16; eyeCount++){
      rotate(eyeCount*TAU/16);
      if(eyeCount < 4){
        imagePlace(redEye, eyeAnchor, 1/4.0, .2);
      } else if (eyeCount < 8){
        imagePlace(greenEye, eyeAnchor, 1/4.0, .2);
      } else if (eyeCount < 12){
        imagePlace(purpleEye, eyeAnchor, 1/4.0, .2);
      } else {
        imagePlace(blueEye, eyeAnchor, 1/4.0, .2);
      }
    }
  }else{
    imagePlace(closedEye, eyeAnchor, 0, .5);
    eyeAnchor.add(0, height*.35);

    for(int eyeCount = 0; eyeCount < 16; eyeCount++){
      rotate(eyeCount*TAU/16);
      imagePlace(closedEye, eyeAnchor, 1/4.0, .2);
    }
  }
  
  //Save first 2 frames and pause animation after they finish
  if(frameCount < 3){
    saveFrame("frames/output_####.png");
  }
}

void imagePlace(PImage name, PVector anchor, float rotate, float scale){
  translate(anchor.x, anchor.y);
  rotate(TAU*rotate);
  image(name, 0, 0, name.width*scale, name.height*scale);
  resetMatrix();
  translate(width*.50, height*.50);
}
