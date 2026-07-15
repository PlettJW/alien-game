class Debris extends Particle {
  final int MAX_LIFE = 225;
  final int MIN_LIFE = 75;
  final int MAX_SIZE = 25;
  final int MIN_SIZE = 4;
  final float MOMENTUM_SCALE = 2;
  final float RAN_SCALE = 1.3;
  color c;
  int size;
  int lifeSpan;
  
  Debris(float x, float y, float z, PVector momentum){
    super(x,y,z);
    this.size = (int)random(MIN_SIZE,MAX_SIZE);
    this.c = color(random(150,255),random(0,75), random(0,75));
    
    lifeSpan = (int)random(MIN_LIFE,MAX_LIFE);
    
    PVector blastRandom = new PVector(random(-RAN_SCALE,RAN_SCALE),random(-RAN_SCALE,RAN_SCALE),random(-RAN_SCALE,RAN_SCALE));
    this.moveDir = momentum.copy().mult(MOMENTUM_SCALE);
    this.moveDir.add(blastRandom);
  }
  @Override
  void move(){
    super.move();
    lifeSpan--;
  }
  
  void draw(){
      fill(c);
      noStroke();
      beginShape(QUAD);
      vertex(center.x-size/2, center.y-size/2, center.z);
      vertex(center.x+size/2, center.y-size/2, center.z);
      vertex(center.x+size/2, center.y+size/2, center.z);
      vertex(center.x-size/2, center.y+size/2, center.z);
      endShape();
  }
}
