class HUD{
  //Constructor
  HUD(){
    position = new PVector(width*.50, height*.04);
    textFill = #aa0000;
    health = 5;
    time = 0;
    kills = 0;
    font = loadFont("AppleMyungjo-48.vlw");
    boxFill = #87889c;
  }
  //Properties
  PVector position;
  color textFill;
  PFont font;
  int health;
  int time;
  int kills;
  color boxFill;
  
  //Methods
  void update(){
    time = int(frameCount/frameRate);
    health = player.health;
  }
  
  void display(){
    rect(width*.20, 0, width*.60, height*.06);
    textAlign(CENTER);
    fill(textFill);
    textSize(24);
    text("Health: "+health, position.x, position.y);
    text("Time: "+time, position.x - width*.20, position.y);
    text("Kills: "+kills, position.x + width*.20, position.y);
  }
}
