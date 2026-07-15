class Player extends Ship {
  final int MOVE_SPD = 9;
  final int ATK_SPD = 10;
  final int DRIFT = 2;
  final int BLT_SIZE = 12;
  final int BLT_SPD = 12;
  PVector home = new PVector(0,0,0);
  int lastATK = 0;
  
  Player(float x, float y, float z, int size) {
    super( x,  y,  z,  size);
    home = new PVector(center.x,center.y,center.z);
  }
  
  @Override
  void shoot(ArrayList<Bullet> bullets) {
    if(lastATK ==0) {
      lastATK = ATK_SPD;
      
      Bullet shot = new Bullet(this.center.x, this.center.y, this.center.z, BLT_SIZE);
      shot.moveDir = new PVector(0,BLT_SPD,0);
      bullets.add(shot);
    }
  }
  
  @Override
  void draw() {
    if(doTextures) {
      fill(15,200,60);
      noStroke();
      PImage img = loadImage("playerShip.png");
      textureMode(NORMAL);
      beginShape(QUAD);
      texture(img);
      vertex(center.x-size/2, center.y-size/2, center.z, 0,1);
      vertex(center.x+size/2, center.y-size/2, center.z, 1,1);
      vertex(center.x+size/2, center.y+size/2, center.z, 1,0);
      vertex(center.x-size/2, center.y+size/2, center.z, 0,0);
      endShape();
    } else {
      fill(15,200,60);
      noStroke();
      beginShape(QUAD);
      vertex(center.x-size/2, center.y-size/2, center.z);
      vertex(center.x+size/2, center.y-size/2, center.z);
      vertex(center.x+size/2, center.y+size/2, center.z);
      vertex(center.x-size/2, center.y+size/2, center.z);
      endShape();
    }
  }
  
  
  void move(int xMove, int yMove) {
    //manage drift
    if(xMove == 0 && yMove ==0) {
      drift();
    } //move normally 
    else { 
       
      moveDir = new PVector(xMove, yMove, 0).mult(MOVE_SPD);
      //keep the player on the screen
      if(Math.abs(center.x+moveDir.x) < width-(size/2) && Math.abs(center.y+moveDir.y) < height-(size/2)){
        move();
      }
    }
    
    //manage atk cooldown
    if(lastATK != 0) {
      lastATK --;
    }
  }
  
  void drift() {
    PVector direction = home.copy().sub(center);
      moveDir = direction.copy().limit(DRIFT);
      if(direction.mag() > moveDir.mag()) {
        move();
      }
  }
}
