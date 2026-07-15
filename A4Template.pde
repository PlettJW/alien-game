
//game settings -----------------------------
final int NUM_STARS = 45;
final int STAR_SIZE_MAX = 25;
final int STAR_SIZE_MIN = 12;
final int MAX_DEBRIS = 15;
final int MIN_DEBRIS = 7;
//game pieces -------------------------------
PVector spawn; 
Player player; 
ArrayList<Bullet> playerShots = new ArrayList<Bullet>(); 
ArrayList<Bullet> alienShots = new ArrayList<Bullet>();
ArrayList<Ship> enemys = new ArrayList<Ship>();
ArrayList<Star> stars = new ArrayList<Star>();
ArrayList<Ship> players = new ArrayList<Ship>();
ArrayList<Debris> explosions = new ArrayList<Debris>();
int wave = 1;
void setup() {
  size(1200, 1200, P3D); // change the dimensions if desired
  textureMode(NORMAL); // use normalized 0..1 texture coords
  textureWrap(REPEAT); // change if desired
  
  frustum(-600, 600, 600, -600, 500, 1000);
  camera(0, 0, 1000, // Camera position at z=1000
         0, 0, 0,    // Look-at point (center of the scene)
         0, 1, 0); 
  
  
  // do any additional setup here
  spawn = new PVector(0,-7*(height/8), 5);
  player = new Player(spawn.x, spawn.y, spawn.z, 120);
  createStars();
  
  createAlien(15,132);
  players.add(player);
}


void draw() {
  background(0,0,0);
  drawStars();
  
  
  
  if(shoot){
    player.shoot(playerShots);
  }
  
  handleBullets(playerShots);
  handleBullets(alienShots);
  
  if(players.size() > 0){
    player.move(xDirect, yDirect);
    player.draw();
  }
  
  handleAliens();
  if(doCollision) {
    collisionDetectBull(players,alienShots);
    collisionDetectBull(enemys,playerShots);
    collisionDetectShip(players,enemys);
  }
  handleExplosions();
}

void makeBoomBoom(float x, float y, float z, PVector momentum) {
  momentum.normalize();
  int debris = (int)random(MIN_DEBRIS, MAX_DEBRIS); //<>//
  
  for(int i=0; i<debris; i++) {
    explosions.add(new Debris(x,y,z,momentum));
  }
}

void handleExplosions() {
  for(int i = explosions.size() - 1; i >= 0; i--){
    Debris curr = explosions.get(i);
    if(curr.lifeSpan < 0){
      explosions.remove(i);
    } else {
      curr.draw();
      curr.move();
    }
  }
}

void handleBullets(ArrayList<Bullet> bullets) {
  int i=0;
  while(i<bullets.size()) {
    Bullet cur = bullets.get(i);
    if(Math.abs(cur.center.x) > width || Math.abs(cur.center.y) > height) {
      bullets.remove(i);
    } else {
      bullets.get(i).draw();
      bullets.get(i).move();
      i++;
    }
  }
}

void createStars() {
  for(int i=0; i<NUM_STARS; i++) {
    int size = (int)random(STAR_SIZE_MIN, STAR_SIZE_MAX);
    stars.add(new Star(random(-width+size/2,width-(size/2)), random(-height+size/2, height-size/2),0, size));
  }
}

void handleAliens() {
  //start the next wave if this is done
  if(enemys.size() == 0){
    wave++;
    for(int i=0; i<wave; i++){
      createAlien(10+i, 132);
    }
  }
  //move all the aliens
 for(int i=0; i<enemys.size();i++) {
   Ship curr = enemys.get(i);
   curr.move();
   curr.draw();
   curr.shoot(alienShots);
 }
}

void createAlien(int z, int size) {
  Alien alien = new Alien(random(-width+size/2,width-(size/2)), random(-height/2, height-size/2),z,size);
  enemys.add(alien);
}

void drawStars(){
  for(int i=0; i<stars.size(); i++){
    stars.get(i).draw();
  }
}

void collisionDetectBull(ArrayList<Ship> ships, ArrayList<Bullet> bullets) {
  for(int i = ships.size() - 1; i >= 0; i--) { // Iterate through ships
    Ship ship = ships.get(i);

    for(int j = bullets.size() - 1; j >= 0; j--) { // Iterate through bullets
      Bullet bullet = bullets.get(j);

      // Check if the bullet and ship are colliding
      if (isCollidingBull(ship, bullet)) {
        // Handle the collision (e.g., remove both ship and bullet)
        makeBoomBoom(ship.center.x,ship.center.y,ship.center.z,ship.moveDir.copy());
        ships.remove(i);
        bullets.remove(j);
        break; // Exit the bullet loop after removing the ship
      }
    }
  }
}

void collisionDetectShip(ArrayList<Ship> ships1, ArrayList<Ship> ships2) {
  for(int i = ships1.size() - 1; i >= 0; i--) { // Iterate through the first list of ships
    Ship ship1 = ships1.get(i);

    for (int j = ships2.size() - 1; j >= 0; j--) { // Iterate through the second list of ships
      Ship ship2 = ships2.get(j);

      // Check if the two ships are colliding
      if(isCollidingShip(ship1, ship2)) {
      // Handle the collision (e.g., remove both ships)
        makeBoomBoom(ship1.center.x,ship1.center.y,ship1.center.z,ship1.moveDir.copy());
        makeBoomBoom(ship2.center.x,ship2.center.y,ship2.center.z,ship2.moveDir.copy());
        ships1.remove(i);
        ships2.remove(j);
        break; // Exit the second ship loop after removing the first ship
      }
    }
  }
}

// Helper method to check collision using a bounding circle
    boolean isCollidingBull(Ship ship, Bullet bullet) {
      PVector shipCenter = ship.center.copy();
      PVector bulletCenter = bullet.center.copy();

      float distanceSquared = PVector.sub(shipCenter, bulletCenter).magSq();
      float combinedSize = ship.size / 2 + bullet.size / 2;

      return distanceSquared <= combinedSize * combinedSize;
    }

    // Overloaded helper method to check collision between two ships
    boolean isCollidingShip(Ship ship1, Ship ship2) {
      PVector center1 = ship1.center;
      PVector center2 = ship2.center;

      float distanceSquared = PVector.sub(center1, center2).magSq();
      float combinedSize = ship1.size / 2 + ship2.size / 2;

      return distanceSquared <= combinedSize * combinedSize;
    }
