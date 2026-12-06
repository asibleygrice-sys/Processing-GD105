//Alex Sibley-Grice
//11/25/26
//GD105, Project 11
//Interactive Word

PFont impact;
Explosion[] explosions;

void setup(){
  size(750,750);
  background(#ffffff);

  impact = loadFont("Impact-160.vlw");
  textFont(impact);
  textAlign(CENTER,CENTER);
  
  explosions = new Explosion[100];
  for(int index = 0; index < explosions.length; index++){
    explosions[index] = new Explosion();
  }
}

void draw(){
  fill(#ffffff, 20);
  square(-10, -10, width + 20);

  for(int index = 0; index < explosions.length; index++){
    explosions[index].update();    
    explosions[index].display();
  }
}
