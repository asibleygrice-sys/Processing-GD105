void mousePressed(){
  stroke(lineStroke);
  strokeWeight(lineWeight);
  line(circlePos.x, circlePos.y, mouseX, mouseY);
}
