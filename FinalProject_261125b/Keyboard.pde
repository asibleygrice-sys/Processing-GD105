void keyPressed(){
  //Activating hold for WASD movement
  switch(key){
    case 'w':
    case 'W':
      player.goingUp = true;
      break;
    case 'a':
    case 'A':
      player.goingLeft = true;
      break;
    case 's':
    case 'S':
      player.goingDown = true;
      break;
    case 'd':
    case 'D':
      player.goingRight = true;
      break;
  }
}

void keyReleased(){
  //Deactivating hold for WASD movement
  switch(key){
    case 'w':
    case 'W':
      player.goingUp = false;
      break;
    case 'a':
    case 'A':
      player.goingLeft = false;
      break;
    case 's':
    case 'S':
      player.goingDown = false;
      break;
    case 'd':
    case 'D':
      player.goingRight = false;
      break;
  }
}
