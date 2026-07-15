class Alien extends Ship {
  final int MAX_SPD = 10;
  final int ATK_SPD = 70;
  final int BLT_SPD = 8;
  final int ANIME_SPD = 3;
  final int NUM_FRAMES = 11;
  final int BLT_SIZE = 15;
  
  boolean moving = false;
  PVector destination = new PVector(0,0,0);
  PVector start = new PVector(0,0,0);
  
  float t;
  float stepSize;
  
  int frameT = ANIME_SPD;
  
  int currFrame = 0;
  int atkCd =0;
  
  
  Alien(float x, float y, float z, int size) {
    super( x,  y,  z,  size);
  }
  
  @Override
  void shoot(ArrayList<Bullet> bullets) {
    int waveScaling = wave*2;
    if(atkCd <= 0) {
      Bullet shot = new Bullet(this.center.x, this.center.y, this.center.z,BLT_SIZE + waveScaling);
      shot.moveDir = player.center.copy().sub(center).normalize().mult(BLT_SPD + waveScaling);
      bullets.add(shot);
      
      atkCd = ATK_SPD;
    }
  }
  
  @Override
  void draw() {
      if(doTextures){
        if(frameT == 0) {
          currFrame++;
          currFrame %= NUM_FRAMES;
          frameT = ANIME_SPD;
        }
    
      fill(15,200,60);
      noStroke();
      PImage img = loadImage("alien" + currFrame + ".png");
      textureMode(NORMAL);
      beginShape(QUAD);
      texture(img);
      vertex(center.x-size/2, center.y-size/2, center.z, 0,1);
      vertex(center.x+size/2, center.y-size/2, center.z, 1,1);
      vertex(center.x+size/2, center.y+size/2, center.z, 1,0);
      vertex(center.x-size/2, center.y+size/2, center.z, 0,0);
      endShape();
    
      frameT--;
    } else {
      fill(15,200,60);
      beginShape(QUAD);
      vertex(center.x-size/2, center.y-size/2, center.z);
      vertex(center.x+size/2, center.y-size/2, center.z);
      vertex(center.x+size/2, center.y+size/2, center.z);
      vertex(center.x-size/2, center.y+size/2, center.z);
      endShape();
    }
     
  }
  
  @Override
  void move() {
    atkCd--;
    //either continue moving or find a new destination 
    //could make it just find a new destination when t>=1 but may use the boolean for a mechanic later 
    if(!moving){
      newDestination();
      moving = true;
    } 
    else{
      t+= stepSize;
      
      float tPrime = (float)(.5*(1-Math.cos(PI*t)));
      center = start.copy().mult(1-tPrime).add(destination.copy().mult(tPrime));
      
      if(t >= 1) {
        moving = false;
      }
    }
  }
  
  //set direction, t, and destination 
  void newDestination() {
    //pick a new destination in the top 3/4 of the screen
    destination = new PVector(random(-width+size/2,width-(size/2)), random(-height/2, height-size/2), center.z);
    start = center.copy();
    moveDir = destination.copy().sub(start);
    float distance = moveDir.mag();
    
    float totalTime = distance/MAX_SPD;
    stepSize = 1/totalTime;
    t = 0;
  }
}
