class Paper {

  // encoded vertex & lerp information for each step
  Segment[][] segmentsPerStep = {

    // step 0
    {
      new Segment(new Vertex(new PVector(400, 100), new PVector(400, 700)),
                  new Vertex(new PVector(700, 400)),
                  new Vertex(new PVector(100, 400)), true, 0),
                  
      new Segment(new Vertex(new PVector(400, 100), new PVector(400, 700)),
                  new Vertex(new PVector(700, 400)),
                  new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(100, 400)), false, 0)
    },

    // step 1
    {
      new Segment(new Vertex(new PVector(400, 700), new PVector(400, 100)),
                  new Vertex(new PVector(700, 400)),
                  new Vertex(new PVector(100, 400)), true, 0),
                  
      new Segment(new Vertex(new PVector(400, 700), new PVector(400, 100)),
                  new Vertex(new PVector(700, 400)),
                  new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(100, 400)), false, 0),
      
      new Segment(new Vertex(new PVector(100, 400)),
                  new Vertex(new PVector(700, 400)),
                  new Vertex(new PVector(400, 700)), false, 0.5)
      
    },

    // step 2
    {
      new Segment(new Vertex(new PVector(100, 400), new PVector(700, 400)),
                  new Vertex(new PVector(400, 100)),
                  new Vertex(new PVector(400, 400)), true, 0),
                  
      new Segment(new Vertex(new PVector(100, 400), new PVector(700, 400)),
                  new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(400, 400)), true, 0),
      
      new Segment(new Vertex(new PVector(100, 400), new PVector(700, 400)),
                  new Vertex(new PVector(700, 400)),
                  new Vertex(new PVector(400, 700)), false, 0),
                  
      new Segment(new Vertex(new PVector(100, 400), new PVector(700, 400)),
                  new Vertex(new PVector(700, 400)),
                  new Vertex(new PVector(400, 100)), false, 0)
    },

    // step 3
    {
      new Segment(new Vertex(new PVector(700, 400), new PVector(100, 400)),
                  new Vertex(new PVector(400, 100)),
                  new Vertex(new PVector(400, 400)), true, 0),
                  
      new Segment(new Vertex(new PVector(700, 400), new PVector(100, 400)),
                  new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(400, 400)), true, 0),
      
      new Segment(new Vertex(new PVector(700, 400), new PVector(100, 400)),
                  new Vertex(new PVector(700, 400)),
                  new Vertex(new PVector(400, 700)), false, 0),
      
      new Segment(new Vertex(new PVector(700, 400), new PVector(100, 400)),
                  new Vertex(new PVector(700, 400)),
                  new Vertex(new PVector(400, 100)), false, 0),
      
      new Segment(new Vertex(new PVector(400, 100)),
                  new Vertex(new PVector (400, 400)),
                  new Vertex(new PVector(400, 700)), false, 0.5)
    },
    
    // step 4
    { 
      new Segment(new Vertex(new PVector(400, 400)),
                  new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(700, 400)), false, 0),
      
      new Segment(new Vertex(new PVector(100, 400), new PVector(400, 700)),
                  new Vertex(new PVector(400, 100), new PVector(700, 400)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(100, 400), new PVector(400, 700)),
                  new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(400, 100), new PVector(700, 400)),
                  new Vertex(new PVector(700, 400)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(100, 400), new PVector(400, 700)),
                  new Vertex(new PVector(400, 100), new PVector(700, 400)),
                  new Vertex(new PVector(550, 250)),
                  new Vertex(new PVector(250, 550)), true, 0.5),
                  
      new Segment(new Vertex(new PVector(250, 250), new PVector(550, 550)),
                  new Vertex(new PVector(550, 250)),
                  new Vertex(new PVector(250, 550)), true, 0.5)
    },
    
    // step 5
    {
      new Segment(new Vertex(new PVector(400, 400)),
                  new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(700, 400)), false, 0),
      
      new Segment(new Vertex(new PVector(400, 700), new PVector(100, 400)),
                  new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(700, 400), new PVector(400, 100)),
                  new Vertex(new PVector(700, 400)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(400, 700), new PVector(100, 400)),
                  new Vertex(new PVector(700, 400), new PVector(400, 100)),
                  new Vertex(new PVector(550, 250)),
                  new Vertex(new PVector(250, 550)), true, 0),
                  
      new Segment(new Vertex(new PVector(550, 550), new PVector(250, 250)),
                  new Vertex(new PVector(550, 250)),
                  new Vertex(new PVector(250, 550)), true, 0),
                  
      new Segment(new Vertex(new PVector(400, 700), new PVector(100, 400)),
                  new Vertex(new PVector(700, 400), new PVector(400, 100)),
                  new Vertex(new PVector(400, 400)), false, 0.5),
                  
      new Segment(new Vertex(new PVector(700, 400), new PVector(400, 100)),
                  new Vertex(new PVector(550, 250)),
                  new Vertex(new PVector(400, 400)), false, 0.5),
      
      new Segment(new Vertex(new PVector(400, 700), new PVector(100, 400)),
                  new Vertex(new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), false, 0.5)
    },
    
    // step 6
    {      
      new Segment(new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(100, 400)),
                  new Vertex(new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
                         
      new Segment(new Vertex(new PVector(100, 400)),
                  new Vertex(new PVector(400, 100), new PVector(100, 400)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(700, 400), new PVector(400, 700)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(400, 100), new PVector(100, 400)),
                  new Vertex(new PVector(550, 250), new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(700, 400), new PVector(400, 700)),
                  new Vertex(new PVector(550, 250), new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(400, 100), new PVector(100, 400)),
                  new Vertex(new PVector(700, 400), new PVector(400, 700)),
                  new Vertex(new PVector(550, 550)),
                  new Vertex(new PVector(250, 250)), true, 0.5),
                  
      new Segment(new Vertex(new PVector(400, 100), new PVector(100, 400)),
                  new Vertex(new PVector(550, 250), new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), true, 0.5),
                  
      new Segment(new Vertex(new PVector(700, 400), new PVector(400, 700)),
                  new Vertex(new PVector(550, 250), new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), true, 0.5)
    },
    
    // step 7
    {
      new Segment(new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(100, 400)),
                  new Vertex(new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
                         
      new Segment(new Vertex(new PVector(100, 400)),
                  new Vertex(new PVector(100, 400), new PVector(400, 100)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(400, 700), new PVector(700, 400)),
                  new Vertex(new PVector(400, 400)), false, 0),
      
      new Segment(new Vertex(new PVector(100, 400), new PVector(400, 100)),
                  new Vertex(new PVector(400, 700), new PVector(700, 400)),
                  new Vertex(new PVector(550, 550)),
                  new Vertex(new PVector(250, 250)), true, 0),
                  
      new Segment(new Vertex(new PVector(100, 400), new PVector(400, 100)),
                  new Vertex(new PVector(250, 550), new PVector(550, 250)),
                  new Vertex(new PVector(400, 400)), true, 0),
                  
      new Segment(new Vertex(new PVector(400, 700), new PVector(700, 400)),
                  new Vertex(new PVector(250, 550), new PVector(550, 250)),
                  new Vertex(new PVector(400, 400)), true, 0),
                  
                        
      new Segment(new Vertex(new PVector(100, 400), new PVector(400, 100)),
                  new Vertex(new PVector(250, 550), new PVector(550, 250)),
                  new Vertex(new PVector(400, 400)), false, 0.5),
                  
      new Segment(new Vertex(new PVector(400, 700), new PVector(700, 400)),
                  new Vertex(new PVector(250, 550), new PVector(550, 250)),
                  new Vertex(new PVector(400, 400)), false, 0.5),
                  
      new Segment(new Vertex(new PVector(100, 400), new PVector(400, 100)),
                  new Vertex(new PVector(250, 250)),
                  new Vertex(new PVector(400, 400)), false, 0.5),
                  
      new Segment(new Vertex(new PVector(400, 700), new PVector(700, 400)),
                  new Vertex(new PVector(550, 550)),
                  new Vertex(new PVector(400, 400)), false, 0.5)
    },
    
    // step 8 (collapse)
    { 
      new Segment(new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
      
      new Segment(new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(550, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
      
      
      new Segment(new Vertex(new PVector(100, 400), new PVector(400, 700)),
                  new Vertex(new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(700, 400), new PVector(400, 700)),
                  new Vertex(new PVector(550, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(100, 400), new PVector(400, 700)),
                  new Vertex(new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), true, 0.5),
                  
      new Segment(new Vertex(new PVector(700, 400), new PVector(400, 700)),
                  new Vertex(new PVector(550, 550)),
                  new Vertex(new PVector(400, 400)), true, 0.5),
      
      new Segment(new Vertex(new PVector(700, 400), new PVector(400, 700)),
                  new Vertex(new PVector(550, 250), new PVector(550, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
      
      new Segment(new Vertex(new PVector(100, 400), new PVector(400, 700)),
                  new Vertex(new PVector(250, 250), new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
      
      new Segment(new Vertex(new PVector(400, 100), new PVector(400, 700)),
                  new Vertex(new PVector(250, 250), new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(400, 100), new PVector(400, 700)),
                  new Vertex(new PVector(550, 250), new PVector(550, 550)),
                  new Vertex(new PVector(400, 400)), false, 0),
                  
      new Segment(new Vertex(new PVector(400, 100), new PVector(400, 700)),
                  new Vertex(new PVector(250, 250), new PVector(250, 550)),
                  new Vertex(new PVector(400, 400)), true, 0.5),
                  
      new Segment(new Vertex(new PVector(400, 100), new PVector(400, 700)),
                  new Vertex(new PVector(550, 250), new PVector(550, 550)),
                  new Vertex(new PVector(400, 400)), true, 0.5)
     
    },
    
    // step 9
    { 
      new Segment(new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(400, 490)),
                  new Vertex(new PVector(310, 490)), false, 0),
                  
      new Segment(new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(400, 490)),
                  new Vertex(new PVector(490, 490)), false, 0),
                   
      new Segment(new Vertex(new PVector(400, 700), new PVector(400,280)),
                  new Vertex(new PVector(400, 400)),
                  new Vertex(new PVector(310, 490)), true, 0),
                  
      new Segment(new Vertex(new PVector(400, 700), new PVector(400,280)),
                  new Vertex(new PVector(400, 400)),
                  new Vertex(new PVector(490, 490)), true, 0),
                  
      new Segment(new Vertex(new PVector(400, 700), new PVector(400,280)),
                  new Vertex(new PVector(400, 490)),
                  new Vertex(new PVector(310, 490)), false, 0.5),
                  
      new Segment(new Vertex(new PVector(400, 700), new PVector(400,280)),
                  new Vertex(new PVector(400, 490)),
                  new Vertex(new PVector(490, 490)), false, 0.5),
                           
      new Segment(new Vertex(new PVector(250, 550), new PVector(400, 490)),
                  new Vertex(new PVector(310, 490)),
                  new Vertex(new PVector(400, 700)), false, 0),
                  
      new Segment(new Vertex(new PVector(250, 550), new PVector(400, 490)),
                  new Vertex(new PVector(310, 490)),
                  new Vertex(new PVector(400, 700)), true, 0.5),
                  
      new Segment(new Vertex(new PVector(250, 550), new PVector(400, 490)),
                  new Vertex(new PVector(310, 490)),
                  new Vertex(new PVector(400, 700), new PVector(400, 280)), true, 0),
                               
      new Segment(new Vertex(new PVector(550, 550), new PVector(400, 490)),
                  new Vertex(new PVector(490, 490)),
                  new Vertex(new PVector(400, 700)), false, 0),
                  
      new Segment(new Vertex(new PVector(550, 550), new PVector(400, 490)),
                  new Vertex(new PVector(490, 490)),
                  new Vertex(new PVector(400, 700)), true, 0.5),
                  
      new Segment(new Vertex(new PVector(550, 550), new PVector(400, 490)),
                  new Vertex(new PVector(490, 490)),
                  new Vertex(new PVector(400, 700), new PVector(400, 280)), true, 0)
                 
    },
    
    // step 10
    {
      new Segment(new Vertex(new PVector(400, 700), new PVector(400, 280)),
                  new Vertex(new PVector(310, 490)),
                  new Vertex(new PVector(400, 490)), true, 0),
                  
      new Segment(new Vertex(new PVector(310, 490)),
                  new Vertex(new PVector(400, 280)),
                  new Vertex(new PVector(400, 490)), true, 0),
      
      new Segment(new Vertex(new PVector(400, 490)),
                  new Vertex(new PVector(400, 280)),
                  new Vertex(new PVector(490, 490)), true, 0),
                  
      new Segment(new Vertex(new PVector(400, 700)),
                  new Vertex(new PVector(400, 490)),
                  new Vertex(new PVector(490, 490)), true, 0)
                  
    },
    
    // step 11
    {
      new Segment(new Vertex(new PVector(400, 700), new PVector(400, 280)),
                  new Vertex(new PVector(400, 490)),
                  new Vertex(new PVector(490, 490)), true, 0),
                  
      new Segment(new Vertex(new PVector(400, 280)),
                  new Vertex(new PVector(310, 490)),
                  new Vertex(new PVector(400, 490)), true, 0),
                  
      new Segment(new Vertex(new PVector(310, 490)),
                  new Vertex(new PVector(400, 280)),
                  new Vertex(new PVector(400, 490)), true, 0),
      
      new Segment(new Vertex(new PVector(400, 490)),
                  new Vertex(new PVector(400, 280)),
                  new Vertex(new PVector(490, 490)), true, 0)
                  
    }
    
  };

  Paper() {
  }

 
 // displays each Segment for the current step
  void display(int currentStep, float t, color col) {
  
    fill(255);
    stroke(0);
  
    beginShape();
    for (int i = 0; i < segmentsPerStep[currentStep].length; i++) {
  
      segmentsPerStep[currentStep][i].display(t, col);
        
    }
    endShape(CLOSE);
  }
}
