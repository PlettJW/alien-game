// player character
final char KEY_LEFT = 'a';
final char KEY_RIGHT = 'd';
final char KEY_UP = 'w';
final char KEY_DOWN = 's';
final char KEY_SHOOT = ' ';

// turn textures or collisions on/off - useful for testing and debugging
final char KEY_TEXTURE = 't';
final char KEY_COLLISION = 'c';

boolean doTextures = false;
boolean doCollision = false;

final int LEFT = -1;
final int RIGHT = 1;

final int UP = 1;
final int DOWN = -1;
int xDirect = 0;
int yDirect = 0;

boolean shoot = false;

void keyPressed() {
  if(key == KEY_LEFT) {
    xDirect += LEFT;
  } else if(key == KEY_RIGHT) {
    xDirect += RIGHT;
  } else if(key == KEY_UP) {
    yDirect += UP;
  } else if(key == KEY_DOWN) {
    yDirect += DOWN;
  } else if(key == KEY_SHOOT) {
    shoot = true;
  } else if(key == KEY_TEXTURE) {
    doTextures = !doTextures;
  } else if(key == KEY_COLLISION) {
    doCollision = !doCollision;
  }
}

void keyReleased() {
  if(key == KEY_LEFT) {
    xDirect -= LEFT;
  } else if(key == KEY_RIGHT) {
    xDirect -= RIGHT;
  } else if(key == KEY_UP) {
    yDirect -= UP;
  } else if(key == KEY_DOWN) {
    yDirect -= DOWN;
  } else if(key == KEY_SHOOT) {
    shoot = false;
  }
}
