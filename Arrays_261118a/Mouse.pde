void mouseDragged(){
  for(int index = 0; index < howMany; index++){
      positions[index].lerp(mouseX, mouseY, 0, 0.001);
  }
}

void mouseReleased(){
  for(int index = 0; index < howMany; index++){
      positions[index].lerp(width*.50, height*.50, 0, -0.3);
  }
}
