class Paper {

  Vertex[][] verticesPerStep = {
    {new Vertex(new PVector(400, 100), new PVector(400, 700)), new Vertex(new PVector(700, 400)), new Vertex(new PVector(400, 700)),  new Vertex(new PVector(100, 400))},
    {new Vertex(new PVector(400, 700), new PVector(400, 100))},
    {},
    {}
  };
  
  
  Paper() {
    
  }
  
  void display(int currentStep, float t) {
    
    beginShape();
    for (int i = 0; i < verticesPerStep[currentStep].length; i++) {

      fill(255);
      stroke(0);
      

        vertex(verticesPerStep[currentStep][i].position(t).x, verticesPerStep[currentStep][i].position(t).y);
      }
      endShape(CLOSE);
    
    println();
    
    
  }
  
  
  
  void update() {
    
  }
  
  
}
