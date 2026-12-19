class Confetti {
  
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  float lifespan;
  float maxLifespan;
  
  float size;
  color col;
  
  Confetti(PVector position_) {
    
    position = position_.copy();
    velocity = new PVector(random(-5, 5), random(-8, 2));
    acceleration = new PVector(0, 0.5);
   
    lifespan = 0;
    maxLifespan = random(10, 50);
   
    size = random(5, 12);
    col = color(random(255), random(255), random(255), random(100,255));
  }
  
  // draws the confetti
  void display() {
    
    noStroke();
    fill(col);
    ellipse(position.x, position.y, size, size);
    
  }
  
  // updates position, velocity, and lifespan
  void update() {
    
    velocity = velocity.add(acceleration);
    position = position.add(velocity);
    
    lifespan++;
  }
}
