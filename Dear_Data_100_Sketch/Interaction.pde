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

  // Constructor, used to initialise each interaction with its data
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

  // Method made using the help of AI tools, converts the opening and closing times of an object into minutes so that a duration can be calculated.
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

      displayMicrowave();
      
    } else if (objectType.equals("Sauce")) {

      displaySauce();
      
    } else if (objectType.equals("Shower Door")) {

      displayShower();
      
    } else if (objectType.equals("Cream")) {

      displayCream();
      
    } else if (objectType.equals("Toothpaste")) {

      displayToothpaste();
      
    } else if (objectType.equals("Water Compartment of an Iron")) {

      displayIron();
      
    } else if (objectType.equals("Cupboard")) {

      displayCupboard();
      
    } else if (objectType.equals("Egg Carton")) {

      displayEggs();
      
    } else if (objectType.equals("Spice")) {

      displaySpice();
      
    } else if (objectType.equals("Chair")) {

      displayChair();
      
    } else if (objectType.equals("Table")) {

      displayTable();
      
    } else if (objectType.equals("Bag")) {

      displayBag();
      
    } else if (objectType.equals("Laptop Case")) {

      displayLaptopCase();
      
    } else if (objectType.equals("Umbrella")) {

      displayUmbrella();
      
    } else if (objectType.equals("Matcha Cup Lid")) {

      displayMatcha();
      
    } else if (objectType.equals("Wardrobe")) {

      displayWardrobe();
      
    } else if (objectType.equals("Coat Pocket")) {

      displayCoat();
      
    } else if (objectType.equals("Washing Machine")) {

      displayWashingMachine();
    }
  }

  void displayDoor() {
    
    if (location.equals("Bathroom") || location.equals("Hallway") || location.equals("Lift Area")) {

      // Door
      if (location.equals("Bathroom")) {
        fill(225);
      } else {
        fill(65);
      }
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
      strokeWeight(1);
      rect(objectX - 20, objectY - 35, 40, 70);

      // Glass pane
      fill(190);
      rect(objectX + 5, objectY - 25, 7, 48);

      // Silver handle
      fill(190);
      rect(objectX - 15, objectY - 3, 12, 5);
      
    } else if (location.equals("College Building Main Entrance") || location.equals("Drysdale Building") || location.equals("Library 6th Floor")) {

      // Glass door
      fill(210);
      stroke(0);
      strokeWeight(1);
      rect(objectX - 20, objectY - 35, 40, 70);

      // Reflection
      stroke(180);
      strokeWeight(2);
      line(objectX - 5, objectY - 25, objectX + 3, objectY - 15);

      // Long oval handle
      noFill();
      if (location.equals("Drysdale Building")) {
        stroke(0);
      } else {
        stroke(170);
      }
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
      
    } else if (location.equals("ELG02")) {

      // Wooden door
      fill(165, 120, 80);
      stroke(0);
      strokeWeight(1);
      rect(objectX - 20, objectY - 35, 40, 70);

      // Glass panel on the right
      fill(190, 215, 225);
      rect(objectX + 7, objectY - 30, 8, 60);

      // Glass reflection
      stroke(235);
      strokeWeight(2);
      line(objectX + 9, objectY - 23, objectX + 13, objectY - 15);

      // Silver oval handle on the left
      fill(185);
      stroke(100);
      strokeWeight(1);
      ellipse(objectX - 12, objectY, 8, 32);
      
    } else if (location.equals("DLG08")) {

      // Yellow metal door
      fill(205, 175, 65);
      stroke(0);
      strokeWeight(1);
      rect(objectX - 20, objectY - 35, 40, 70);

      // Black oval handle
      fill(20);
      stroke(0);
      strokeWeight(1);
      ellipse(objectX - 12, objectY, 8, 32);
      
    } else if (location.equals("Library")) {

      // Wooden door
      fill(165, 120, 80);
      stroke(0);
      strokeWeight(1);
      rect(objectX - 20, objectY - 35, 40, 70);

      // Glass panel on the right
      fill(190, 215, 225);
      rect(objectX + 7, objectY - 30, 8, 60);

      // Glass reflection
      stroke(235);
      strokeWeight(2);
      line(objectX + 9, objectY - 23, objectX + 13, objectY - 15);

      // Silver oval handle on the left
      fill(185);
      stroke(100);
      strokeWeight(1);
      ellipse(objectX - 12, objectY, 8, 32);

      // Library label
      fill(255);
      textSize(10);
      textAlign(CENTER, CENTER);
      text("Library", objectX - 3, objectY - 20);
      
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

  void displayLaptop() {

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

  void displayAirPods() {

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

  void displaySinkTap() {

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

  void displayNotebook() {

    // Notebook cover
    fill(55, 105, 155);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 20, objectY - 30, 40, 60, 3);

    // Label on cover
    fill(190);
    rect(objectX - 10, objectY - 18, 20, 12);

    // Fabric strip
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

  void displayFridge() {

    // Fridge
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

  void displayMicrowave() {

    // Microwave body
    fill(190);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 30, objectY - 22, 60, 44);

    // Microwave window
    fill(65);
    rect(objectX - 25, objectY - 16, 39, 32);

    // Door handle
    stroke(0);
    fill(130);
    rect(objectX + 9, objectY - 13, 3, 27);

    // Control panel buttons
    fill(210);
    rect(objectX + 19, objectY - 17, 8, 7);

    ellipse(objectX + 23, objectY - 4, 6, 6);

    ellipse(objectX + 20, objectY + 8, 3, 3);
    ellipse(objectX + 26, objectY + 8, 3, 3);
    ellipse(objectX + 20, objectY + 14, 3, 3);
    ellipse(objectX + 26, objectY + 14, 3, 3);
  }

  void displaySauce() {
    
    // Bottle body
    fill(155, 58, 58);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 16, objectY - 25, 32, 50, 5);

    // Bottle cap
    fill(155, 58, 58);
    rect(objectX - 17, objectY - 30, 34, 7, 3);

    // Nozzle
    fill(155, 58, 58);
    triangle(objectX - 5, objectY - 30,
      objectX + 5, objectY - 30,
      objectX, objectY - 42);

    // Tomato logo
    fill(144, 16, 16);
    ellipse(objectX, objectY, 17, 14);

    // Tomato leaf
    fill(70, 120, 65);
    triangle(objectX - 5, objectY - 7, objectX + 5, objectY - 7, objectX, objectY - 12);
  }

  void displayShower() {

    // Left glass panel
    fill(220, 235, 245);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 26, objectY - 32, 25, 64);

    // Right glass panel
    rect(objectX + 1, objectY - 32, 25, 64);

    // Outer frame
    fill(100);
    rect(objectX - 29, objectY - 37, 58, 5);
    rect(objectX - 29, objectY + 32, 58, 5);
    rect(objectX - 29, objectY - 32, 4, 64);
    rect(objectX + 25, objectY - 32, 4, 64);

    // Centre divider
    rect(objectX - 1, objectY - 32, 3, 64);

    // Door handle
    fill(90);
    rect(objectX - 23, objectY - 7, 5, 18);

    // Glass reflections
    stroke(160, 185, 205);
    strokeWeight(1);

    line(objectX - 19, objectY - 23, objectX - 10, objectY - 13);
    line(objectX - 17, objectY - 13, objectX - 8, objectY - 3);
    line(objectX + 7, objectY - 20, objectX + 16, objectY - 10);
    line(objectX + 11, objectY - 10, objectX + 20, objectY);
  }

  void displayCream() {

    // Container
    fill(245);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 17, objectY - 15, 34, 35, 7);

    // Lid
    fill(190, 135, 150);
    rect(objectX - 17, objectY - 20, 34, 12, 6);

    // Lid separation line
    stroke(0);
    line(objectX - 16, objectY - 8, objectX + 16, objectY - 8);

    // Nivea logo
    fill(0, 55, 120);
    stroke(0);
    ellipse(objectX, objectY + 7, 20, 20);

    fill(255);
    textSize(5);
    textAlign(CENTER, CENTER);
    text("NIVEA", objectX, objectY + 7);
  }

  void displayToothpaste() {

    // Tube
    fill(245);
    stroke(0);
    strokeWeight(1);
    quad(objectX - 19, objectY - 10,
      objectX + 23, objectY - 13,
      objectX + 23, objectY + 13,
      objectX - 19, objectY + 10);

    // Blue label
    fill(65, 135, 195);
    quad(objectX - 5, objectY - 11,
      objectX + 20, objectY - 13,
      objectX + 20, objectY + 13,
      objectX - 5, objectY + 11);

    // Tube neck
    fill(220);
    rect(objectX - 23, objectY - 7, 4, 14);

    // Cap
    fill(235);
    rect(objectX - 31, objectY - 8, 8, 16, 2);
  }

  void displayIron() {

    // Iron body
    fill(210);
    stroke(0);
    strokeWeight(1);
    triangle(objectX, objectY - 27,
      objectX - 25, objectY + 23,
      objectX + 25, objectY + 23);

    // Handle outline
    fill(75);
    stroke(0);
    rect(objectX - 9, objectY - 5, 18, 25, 8);

    // Handle opening
    fill(210);
    noStroke();
    rect(objectX - 5, objectY - 2, 10, 17, 5);

    // Water compartment
    fill(100, 185, 220);
    stroke(0);
    ellipse(objectX, objectY - 14, 7, 7);
  }

  void displayCupboard() {

    // Cupboard
    fill(30, 45, 85);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 25, objectY - 20, 50, 40);

    // Centre division between doors
    line(objectX, objectY - 20, objectX, objectY + 20);

    // Left silver handle
    fill(190);
    rect(objectX - 5, objectY - 6, 3, 13, 2);

    // Right silver handle
    rect(objectX + 2, objectY - 6, 3, 13, 2);
  }

  void displayEggs() {

    // Open lid
    fill(215, 195, 160);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 25, objectY - 32, 50, 18, 3);

    // Inner lid
    fill(190, 170, 140);
    rect(objectX - 21, objectY - 28, 42, 10, 2);

    // Carton base
    fill(195, 175, 140);
    rect(objectX - 25, objectY - 10, 50, 25, 4);

    // Eggs
    fill(245, 235, 210);
    ellipse(objectX - 15, objectY - 2, 12, 17);
    ellipse(objectX, objectY - 2, 12, 17);
    ellipse(objectX + 15, objectY - 2, 12, 17);

    // Front edge of carton for perspective
    fill(215, 195, 160);
    rect(objectX - 25, objectY + 8, 50, 7, 2);
  }

  void displaySpice() {
    
    // Jar
    fill(235);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 15, objectY - 22, 30, 44, 4);

    // Paprika inside jar
    fill(165, 75, 45);
    rect(objectX - 14, objectY + 3, 28, 18);

    // Yellow lid
    fill(245, 175, 20);
    rect(objectX - 15, objectY - 29, 30, 13, 3);


    // White label
    fill(255);
    rect(objectX - 14, objectY - 8, 28, 12);

    // Paprika label
    fill(0);
    textSize(10);
    textAlign(CENTER, CENTER);
    text("P", objectX, objectY - 2);
  }

  void displayChair() {

    // Chair backrest
    fill(155, 190, 185);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 15, objectY - 23, 30, 28, 4);

    // Seat
    fill(155, 190, 185);
    rect(objectX - 18, objectY + 5, 36, 8, 3);

    // Left support
    line(objectX - 13, objectY + 13, objectX - 13, objectY + 30);

    // Right support
    line(objectX + 13, objectY + 13, objectX + 13, objectY + 30);

    // Chair base
    line(objectX - 18, objectY + 30, objectX + 18, objectY + 30);
  }

  void displayTable() {

    // Chair backrest
    fill(155, 190, 185);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 15, objectY - 23, 30, 28, 4);

    // Chair seat
    rect(objectX - 18, objectY + 5, 36, 8, 3);

    // Chair supports
    line(objectX - 13, objectY + 13, objectX - 13, objectY + 30);
    line(objectX + 13, objectY + 13, objectX + 13, objectY + 30);

    // Chair base
    line(objectX - 18, objectY + 30, objectX + 18, objectY + 30);

    // Table support arm
    stroke(80);
    strokeWeight(2);
    line(objectX + 13, objectY + 5, objectX + 30, objectY - 10);

    // Pull-out table surface
    fill(205);
    stroke(0);
    strokeWeight(1);
    rect(objectX + 10, objectY - 18, 38, 7, 2);
  }

  void displayBag() {
    
    // Shoulder straps behind bag
    noFill();
    stroke(15);
    strokeWeight(4);
    arc(objectX - 20, objectY + 5, 17, 43, HALF_PI, PI + HALF_PI);
    arc(objectX + 20, objectY + 5, 17, 43, -HALF_PI, HALF_PI);

    // Backpack body
    fill(35);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 22, objectY - 27, 44, 55, 9);

    // Top handle
    noFill();
    stroke(0);
    strokeWeight(3);
    arc(objectX, objectY - 26, 14, 12, PI, TWO_PI);

    // NIKE lettering
    fill(255);
    textSize(10);
    textAlign(CENTER, CENTER);
    text("NIKE", objectX, objectY - 10);

    // Front pocket
    fill(50);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 16, objectY + 2, 32, 20, 5);
  }

  void displayLaptopCase() {

    // Laptop sleeve
    fill(35);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 33, objectY - 23, 66, 46, 5);

    // Zip along the top edge
    stroke(160);
    strokeWeight(2);
    line(objectX - 27, objectY - 17, objectX + 27, objectY - 17);

    // Zip slider
    fill(180);
    stroke(0);
    strokeWeight(1);
    rect(objectX + 22, objectY - 20, 6, 7, 1);
  }

  // Coded with the help of AI tools.
  void displayUmbrella() {

    // Umbrella canopy
    fill(145, 160, 130);
    stroke(0);
    strokeWeight(1);
    arc(objectX, objectY - 8, 60, 38, PI, TWO_PI, CHORD);

    // Canopy panels
    line(objectX, objectY - 27, objectX - 15, objectY - 8);
    line(objectX, objectY - 27, objectX + 15, objectY - 8);

    // Umbrella shaft
    stroke(80);
    strokeWeight(2);
    line(objectX, objectY - 8, objectX, objectY + 25);

    // Brown curved handle
    noFill();
    stroke(110, 75, 45);
    strokeWeight(4);
    line(objectX, objectY + 25, objectX, objectY + 30);
    arc(objectX - 5, objectY + 30, 12, 12, 0, HALF_PI);
  }

  void displayMatcha() {

    // Transparent lid
    fill(195, 198, 198);
    stroke(110);
    strokeWeight(1);
    ellipse(objectX, objectY, 40, 40);

    // Inner lid detail
    stroke(155);
    ellipse(objectX, objectY, 31, 31);

    // Straw opening
    fill(255);
    stroke(230);
    ellipse(objectX, objectY, 9, 9);
  }

  void displayWardrobe() {
    
    // Left wardrobe door
    fill(225);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 25, objectY - 35, 25, 70);

    // Right wardrobe door
    rect(objectX, objectY - 35, 25, 70);

    // Left silver handle
    fill(145);
    rect(objectX - 5, objectY - 7, 4, 17, 1);

    // Right silver handle
    rect(objectX + 1, objectY - 7, 4, 17, 1);
  }

  void displayCoat() {

    // Pocket
    fill(35);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 22, objectY - 17, 44, 34, 5);

    // Zipper
    stroke(150);
    strokeWeight(2);
    line(objectX - 17, objectY - 12, objectX + 17, objectY - 12);

    // Zipper pull
    fill(170);
    stroke(0);
    strokeWeight(1);
    rect(objectX + 14, objectY - 15, 5, 6, 1);

    // SUPERDRY logo
    fill(230, 105, 35);
    textSize(7);
    textAlign(CENTER, CENTER);
    text("SUPERDRY", objectX, objectY + 3);
  }

  void displayWashingMachine() {

    // Washing machine body
    fill(205);
    stroke(0);
    strokeWeight(1);
    rect(objectX - 30, objectY - 35, 60, 70, 4);

    // Control panel
    fill(185);
    rect(objectX - 26, objectY - 29, 52, 15, 2);
    fill(220);
    rect(objectX - 23, objectY - 25, 17, 7, 2);
    fill(100);
    ellipse(objectX + 12, objectY - 21, 12, 12);

    // Washing machine door
    fill(100);
    stroke(0);
    ellipse(objectX, objectY + 9, 43, 43);

    // Glass window
    fill(65, 100, 115);
    ellipse(objectX, objectY + 9, 33, 33);

    // Door reflection
    stroke(180);
    strokeWeight(2);
    line(objectX - 8, objectY + 1, objectX - 2, objectY - 3);
  }
}
