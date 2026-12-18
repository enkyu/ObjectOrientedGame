class Paper {

  Vertex[][] verticesPerStep = {
    {new Vertex(new PVector(400, 100), new PVector(400, 700)), new Vertex(new PVector(700, 400)), new Vertex(new PVector(400, 700)),  new Vertex(new PVector(100, 400))},
    {new Vertex(new PVector(400, 700), new PVector(400, 100)), new Vertex(new PVector(700, 400)), new Vertex(new PVector(400, 700)),  new Vertex(new PVector(100, 400))},
    
    {new Vertex(new PVector(100, 400), new PVector(700, 400)), new Vertex(new PVector(400, 100)), new Vertex(new PVector(700, 400)),  new Vertex(new PVector(400, 700))},
    {new Vertex(new PVector(700, 400), new PVector(100, 400)), new Vertex(new PVector(400, 100)), new Vertex(new PVector(700, 400)),  new Vertex(new PVector(400, 700))},
    
    {new Vertex(new PVector(100, 400), new PVector(400, 700)), new Vertex(new PVector(400, 100), new PVector(700, 400)), new Vertex(new PVector (700, 400)), new Vertex(new PVector(400, 700))},
    {new Vertex(new PVector(400, 700), new PVector(100, 400)), new Vertex(new PVector(700, 400), new PVector(400, 100)), new Vertex(new PVector (700, 400)), new Vertex(new PVector(400, 700))},
    
    {new Vertex(new PVector(400, 100), new PVector(100, 400)), new Vertex(new PVector(700, 400), new PVector(400, 700)), new Vertex(new PVector (400, 700)), new Vertex(new PVector(100, 400))},
    {new Vertex(new PVector(100, 400), new PVector(400, 100)), new Vertex(new PVector(400, 700), new PVector(700, 400)), new Vertex(new PVector (400, 700)), new Vertex(new PVector(100, 400))},
    
    {new Vertex(new PVector(100, 400), new PVector(400, 700)), new Vertex(new PVector(250, 250), new PVector(250, 550)), new Vertex(new PVector(400, 100), new PVector(400, 700)), new Vertex(new PVector(550, 250), new PVector(550, 550)), new Vertex(new PVector(700, 400), new PVector(400, 700)), new Vertex(new PVector(400, 700)), new Vertex(new PVector(400, 700))},                                                                                                                                                    
    
    {},
    {},
    {},
    {},
    {},
    {},
    {},
    {},
    {},
    {}
  };
  
  
  Paper() {
    
  }
  
  void display(int currentStep, float t) {
    
    fill(255);
    stroke(0);
      
    beginShape();
    for (int i = 0; i < verticesPerStep[currentStep].length; i++) {
      vertex(verticesPerStep[currentStep][i].position(t).x, verticesPerStep[currentStep][i].position(t).y);
    }
    endShape(CLOSE); 
    
  }
  
  
  
  void update() {
    
  }
  
  
}
