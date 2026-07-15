class Star extends Particle {
  int size;
  
  Star(float x, float y, float z, int size) {
    super(x,y,z);
    this.size = size;
  }
  
  void draw() {
    fill(250,250,250);
    beginShape();
    vertex(center.x,center.y+size, center.z);
    vertex(center.x+(size/4),center.y+(size/4),center.z);
    vertex(center.x+size,center.y,center.z);
    vertex(center.x+(size/4),center.y-(size/4),center.z);
    vertex(center.x,center.y-size,center.z);
    vertex(center.x-(size/4),center.y-(size/4),center.z);
    vertex(center.x-size,center.y,center.z);
    vertex(center.x-(size/4),center.y+(size/4),center.z);
    endShape();
  }
}
