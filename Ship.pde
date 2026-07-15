abstract class Ship extends Particle {
  
  int size;
  
  Ship(float x, float y, float z, int size) {
    super(x,y,z);
    this.size = size;
  }
  
  void draw() {};
  
  void shoot(ArrayList<Bullet> bullets){};
  
  
  
}
