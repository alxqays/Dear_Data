class Interaction {
  String date;
  String objectType;
  String timeOpened;
  String timeClosed;
  String location;
  String reason;
  int duration;

  float objectX;
  float objectY;

  //Constructor method
  Interaction(String inputDate, String inputObjectType, String inputTimeOpened, String inputTimeClosed, String inputLocation, String inputReason) {
    date = inputDate;
    objectType = inputObjectType;
    timeOpened = inputTimeOpened;
    timeClosed = inputTimeClosed;
    location = inputLocation;
    reason = inputReason;

    int opened = convertTime(timeOpened);
    int closed = convertTime(timeClosed);

    duration = closed - opened;
  }

  //Method made using the help of AI tools.
  int convertTime(String time) {
    String[] parts = time.split(":");

    int hours = Integer.parseInt(parts[0]);
    int minutes = Integer.parseInt(parts[1]);

    return hours * 60 + minutes;
  }

  void display() {
    if (objectType.equals("Laptop")) {

      displayLaptop();
      
    } else if (objectType.equals("AirPods Case")) {

      displayAirPods();
      
    } else if (objectType.equals("Door")) {

      displayDoor();
      
    } else if (objectType.equals("Sink Tap")) {

      displaySinkTap();
      
    } else if (objectType.equals("Notebook")) {

      displayNotebook();
      
    } else if (objectType.equals("Fridge")) {

      displayFridge();
      
    } else if (objectType.equals("Microwave")) {

      // Microwave illustration goes here
    } else if (objectType.equals("Sauce")) {

      // Sauce illustration goes here
    } else if (objectType.equals("Shower Door")) {

      // Shower door illustration goes here
    } else if (objectType.equals("Cream")) {

      // Cream illustration goes here
    } else if (objectType.equals("Toothpaste")) {

      // Toothpaste illustration goes here
    } else if (objectType.equals("Water Compartment of an Iron")) {

      // Iron illustration goes here
    } else if (objectType.equals("Cupboard")) {

      // Cupboard illustration goes here
    } else if (objectType.equals("Egg Carton")) {

      // Egg carton illustration goes here
    } else if (objectType.equals("Spice")) {

      // Spice illustration goes here
    } else if (objectType.equals("Chair")) {

      // Chair illustration goes here
    } else if (objectType.equals("Table")) {

      // Table illustration goes here
    } else if (objectType.equals("Bag")) {

      // Bag illustration goes here
    } else if (objectType.equals("Laptop Case")) {

      // Laptop case illustration goes here
    } else if (objectType.equals("Umbrella")) {

      // Umbrella illustration goes here
    } else if (objectType.equals("Matcha Cup Lid")) {

      // Illustration here
    } else if (objectType.equals("Wardrobe")) {

      // Wardrobe illustration goes here
    } else if (objectType.equals("Coat Pocket")) {

      // Coat pocket illustration goes here
    } else if (objectType.equals("Washing Machine")) {

      // Washing machine illustration goes here
    }
  }

  void displayDoor() {
    if (location.equals("Bathroom") || location.equals("Hallway") || location.equals("Lift Area")) {

      // Door
      fill(65);
      stroke(0);
      strokeWeight(1);
      rect(objectX - 20, objectY - 35, 40, 70);

      // Silver handle
      fill(190);
      rect(objectX - 15, objectY - 3, 12, 5);
      
    } else if (location.equals("Bedroom")) {

      // Door
      fill(65);
      stroke(0);
      strokeWeight(1);
      rect(objectX - 20, objectY - 35, 40, 70);

      // Silver handle
      fill(190);
      rect(objectX - 15, objectY - 3, 12, 5);

      // Electronic lock
      rect(objectX + 2, objectY - 5, 7, 10);

      // Room number
      ellipse(objectX, objectY - 20, 12, 12);
      fill(0);
      textSize(8);
      textAlign(CENTER, CENTER);
      text("E", objectX, objectY - 20);

    } else if (location.equals("Flat")) {

      // Door
      fill(65);
      stroke(0);
      strokeWeight(1);
      rect(objectX - 20, objectY - 35, 40, 70);

      // Silver handle
      fill(190);
      rect(objectX - 15, objectY - 3, 12, 5);

      // Electronic lock
      rect(objectX + 2, objectY - 5, 7, 10);

      // Flat number
      ellipse(objectX, objectY - 20, 16, 16);
      fill(0);
      textSize(5);
      textAlign(CENTER, CENTER);
      text("2304", objectX, objectY - 20);

    } else if (location.equals("Kitchen")) {

      // Door
      fill(65);
      stroke(0);
      rect(objectX - 20, objectY - 35, 40, 70);

      // Glass pane
      fill(190);
      rect(objectX + 5, objectY - 25, 7, 48);

      // Silver handle
      fill(190);
      rect(objectX - 15, objectY - 3, 12, 5);

    } else if (location.equals("College Building Main Entrance")) {

      // Glass door
      fill(210);
      stroke(0);
      strokeWeight(1);
      rect(objectX - 20, objectY - 35, 40, 70);

      // Long oval handle
      noFill();
      stroke(170);
      strokeWeight(3);
      ellipse(objectX - 10, objectY, 8, 32);

    } else if (location.equals("Tait Building")) {

      // Door
      fill(65);
      stroke(0);
      strokeWeight(1);
      rect(objectX - 20, objectY - 35, 40, 70);

      // Silver rectangular handle
      fill(190);
      rect(objectX - 15, objectY - 8, 8, 18);

    } else if (location.equals("Great Hall")) {

      // Dark wooden door
      fill(75, 40, 20);
      stroke(0);
      strokeWeight(1);
      rect(objectX - 20, objectY - 35, 40, 70);

      // Glass panes
      fill(180);
      rect(objectX - 10, objectY - 23, 8, 12);
      rect(objectX + 2, objectY - 23, 8, 12);

      rect(objectX - 10, objectY - 8, 8, 12);
      rect(objectX + 2, objectY - 8, 8, 12);

      rect(objectX - 10, objectY + 7, 8, 12);
      rect(objectX + 2, objectY + 7, 8, 12);

      // Black oval handle
      fill(0);
      stroke(0);
      ellipse(objectX - 15, objectY, 6, 20);

    } else if (location.equals("C313")) {

      // Brown wooden door
      fill(130, 80, 40);
      stroke(0);
      strokeWeight(1);
      rect(objectX - 20, objectY - 35, 40, 70);

      // Gold handle
      fill(210, 170, 50);
      rect(objectX - 15, objectY - 3, 12, 5);

      // Default door
    } else {

      fill(65);
      stroke(0);
      strokeWeight(1);
      rect(objectX - 20, objectY - 35, 40, 70);

      fill(190);
      rect(objectX - 15, objectY - 3, 12, 5);
    }
  }
  
  void displayLaptop(){
    
    // Laptop screen
    fill(65);
    stroke(0);
    strokeWeight(1.5);
    rect(objectX - 27, objectY - 45, 54, 43);
    
    // Screen display
    fill(175);
    rect(objectX - 23, objectY - 41, 46, 35);
    
    // Camera
    fill(30);
    rect(objectX - 5, objectY - 45, 10, 3);
    
    // Keyboard base
    fill(85);
    quad(objectX - 27, objectY - 2, objectX + 27, objectY - 2, objectX + 36, objectY + 30, objectX - 36, objectY + 30);
    
    // Keyboard
    fill(45);
    quad(objectX - 20, objectY + 2, objectX + 20, objectY + 2, objectX + 25, objectY + 16, objectX - 25, objectY + 16);
    
    // Keys
    stroke(130);
    line(objectX - 24, objectY + 7, objectX + 24, objectY + 7);
    line(objectX - 25, objectY + 12, objectX + 25, objectY + 12);
    line(objectX - 10, objectY + 2, objectX - 13, objectY + 16);
    line(objectX, objectY + 2, objectX, objectY + 16);
    line(objectX + 10, objectY + 2, objectX + 13, objectY + 16);
    
    // Mousepad
    stroke(35);
    fill(110);
    quad(objectX - 12, objectY + 19, objectX + 12, objectY + 19, objectX + 14, objectY + 26, objectX - 14, objectY + 26);
  }
  
  void displayAirPods(){
    
    // Case
    fill(245);
    stroke(25);
    strokeWeight(1);
    rect(objectX - 27, objectY - 18, 54, 36, 12);
    
    // Lid
    line(objectX - 26, objectY - 4, objectX + 26, objectY - 4);
    
    // Hinge
    fill(245);
    rect(objectX - 11, objectY - 6, 22, 4, 3);
  }
  
  void displaySinkTap(){
    
    // Tap spout
    noFill();
    stroke(25);
    strokeWeight(2);
    arc(objectX, objectY - 4, 36, 49, PI, TWO_PI);
    line(objectX - 18, objectY - 4, objectX - 18, objectY + 30);
    
    // Water outlet
    fill(245);
    stroke(25);
    strokeWeight(1);
    rect(objectX + 11, objectY - 4, 14, 15, 3);

    // Left handle
    fill(245);
    stroke(25);
    strokeWeight(1);
    rect(objectX - 46, objectY + 26, 21, 8, 6);

    // Right handle
    rect(objectX - 11, objectY + 26, 21, 8, 6);

    // Handle bases
    rect(objectX - 40, objectY + 34, 9, 6);
    rect(objectX - 5, objectY + 34, 9, 6);
  }
  
  void displayNotebook(){
    
    // Notebook cover
    fill(55, 105, 155);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 20, objectY - 30, 40, 60, 3);

    // Label on cover
    fill(190);
    rect(objectX - 10, objectY - 18, 20, 12);

    // Strip
    stroke(0);
    strokeWeight(1);
    line(objectX + 15, objectY - 27, objectX + 15, objectY + 27);

    // Spiral binding
    stroke(0);
    noFill();
    ellipse(objectX - 21, objectY - 21, 7, 7);
    ellipse(objectX - 21, objectY - 7, 7, 7);
    ellipse(objectX - 21, objectY + 7, 7, 7);
    ellipse(objectX - 21, objectY + 21, 7, 7);
  }
  
  void displayFridge(){
    
    // Main fridge
    fill(210);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 20, objectY - 35, 40, 70);

    // Freezer divider
    line(objectX - 20, objectY - 12, objectX + 20, objectY - 12);

    // Freezer handle
    fill(90);
    rect(objectX - 13, objectY - 28, 4, 12);

    // Fridge handle
    rect(objectX - 13, objectY - 5, 4, 27);
  }
  
}
