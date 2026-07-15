abstract class Particle {
  PVector center = new PVector(0,0,0);
  PVector moveDir = new PVector(0,0,0);
  
   Particle(float x, float y, float z) {
    this.center.x = x;
    this.center.y = y;
    this.center.z = z;
  }
  
  
  void draw(){};
  
  void move(){
    center.add( moveDir);
  }
}
