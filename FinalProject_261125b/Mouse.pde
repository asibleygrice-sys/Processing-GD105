void mousePressed(){
  for(int index = 0; index < explosions.length; index++){
    explosions[index].spawn(mouseX, mouseY);
  }
}
