void mousePressed(){
  mouseHeld = true;
  
  //rotates turtles to mouse
  //mousePos = new PVector(mouseX, mouseY);
  //for(int index = 0; index < turtles.length; index++){
  //  turtles[index].turn(PVector.angleBetween(turtles[index].heading, mousePos));
  //}
}

void mouseReleased(){
  mouseHeld = false;
}
