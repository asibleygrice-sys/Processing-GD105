void keyPressed(){
  //WASD movement for circle
  if(key == 'w' | key == 'W'){
    circlePos.add(0, -height*.10);
  }
  if(key == 'a' | key == 'A'){
    circlePos.add(-width*.10, 0);
  }
  if(key == 's' | key == 'S'){
    circlePos.add(0, height*.10);
  }
  if(key == 'd' | key == 'D'){
    circlePos.add(width*.10, 0);
  }
  
  //color changes
  if(key == 'c' | key == 'C'){
    circleFill = color(random(150, 255), random(150, 255), random(150, 255));
  }
  if(key == 'l' | key == 'L'){
    lineStroke = color(random(50, 150), random(50, 150), random(50, 150));
  }
  
  //circle size
  if(key == '1'){
    circleSize = circleSize + width*.05;
  }
  if(key == '2'){
    circleSize = circleSize - width*.05;
  }
  //Line size
  if(key == '3'){
    lineWeight++;
  }
  if(key == '4'){
    lineWeight = constrain(lineWeight-1, 1, 100);
  }
  
  //Save output
  if(key == ' '){
    save("output.png");
    println("saved!");
  }
}
