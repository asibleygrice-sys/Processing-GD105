//Alex Sibley-Grice
//12/3/26
//GD105, Final Project

Player player;
Star[] stars;
HUD hud;
Explosion[] explosions;
Meteor[] meteors;

void setup(){
  size(750,750);
  background(#000000);
  
  player = new Player();
  stars = new Star[100];
  for(int index = 0; index < stars.length; index++){
    stars[index] = new Star();
  }
  hud = new HUD();  
  explosions = new Explosion[100];
  for(int index = 0; index < explosions.length; index++){
    explosions[index] = new Explosion();
  }
  meteors = new Meteor[3];
  for(int index = 0; index < meteors.length; index++){
    meteors[index] = new Meteor();
    meteors[index].spawn();
  }
}

void draw(){
  background(#000000);
  for(int index = 0; index < stars.length; index++){
    stars[index].display();
  }
  
  for(int index = 0; index < meteors.length; index++){
    meteors[index].update();    
    meteors[index].display(); 
  }
    
  for(int index = 0; index < explosions.length; index++){
    explosions[index].update();    
    explosions[index].display();
  }
  
  player.display();
  player.update();
  
  textFont(hud.font);
  hud.display();
  hud.update();
}
