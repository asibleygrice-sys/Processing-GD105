void keyPressed(){  
  //Side Lengths
  if(key == '1'){
    sideLength += random(4, 8);
  } 
  if(key == '2'){
    sideLength += -random(4, 8);
  }
  
  //Save output
  if(key == ' '){
    save("output.png");
    println("saved!");
  }
}
