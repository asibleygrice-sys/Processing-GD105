void keyPressed(){
  //Save output
  if(key == ' '){
    save("output.png");
    println("saved!");
  }
  
  //acceleration
  switch(key){
    case 'f':
    case 'F':
      for(int index = 0; index < turtles.length; index++){
        turtles[index].speedingUp = true;
        turtles[index].slowingDown = false;
      }
      break;
  }
}

void keyReleased(){
  //decceleration
  switch(key){
    case 'f':
    case 'F':
      for(int index = 0; index < turtles.length; index++){
        turtles[index].slowingDown = true;
        turtles[index].speedingUp = false;
      }
      break;
  }
}
