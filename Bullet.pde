class Bullet extends Particle {
  int size;
  Bullet(float x, float y, float z, int size) {
    super(x,y,z);
    this.size = size;
  }
  
  void draw() {
    fill(15,200,60);
    beginShape(QUAD);
    vertex(center.x-size/2, center.y-size/2, center.z);
    vertex(center.x+size/2, center.y-size/2, center.z);
    vertex(center.x+size/2, center.y+size/2, center.z);
    vertex(center.x-size/2, center.y+size/2, center.z);
    endShape();
  }
  
  
}
