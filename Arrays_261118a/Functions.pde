color randomColor(){
  return color(random(150, 255));
}

PVector randomPVector(){
  PVector spot = new PVector(random(width), random(height));
  return spot;
}

float randomRotation(){
  return 1/random(howMany);
}

void drawSquare(PVector anchor, float sides, float rotate, color fill){
  noStroke();
  fill(fill);
  rectMode(CENTER);
  pushMatrix();
  translate(anchor.x, anchor.y);
  rotate(TAU*rotate);
  rect(0, 0, sides, sides);
  popMatrix();
}
