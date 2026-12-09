//Variable, of type table, named 'data' that holds the contents of the csv file
Table data;

ArrayList<Interaction> interactions = new ArrayList<Interaction>();
ArrayList<String> dates = new ArrayList<String>();
ArrayList<Interaction> dailyInteractions = new ArrayList<Interaction>();

String selectedDate = "";

// Setting some flags
Interaction selectedInteraction = null;

boolean showInfoPanel = false;

void setup() {

  fullScreen();

  data = loadTable("Dear Data 100.csv", "header");

  for (int i=0; i < data.getRowCount(); i++) {
    TableRow row = data.getRow(i);

    String date = row.getString("Date");
    //If this date is NOT already in the ArrayList, add it.
    if (!dates.contains(date)) {
      dates.add(date);
    }
    String objectType = row.getString("Object");
    String timeOpened = row.getString("Time Opened");
    String timeClosed = row.getString("Time Closed");
    String location = row.getString("Location");
    String reason = row.getString("Reason");

    Interaction interaction = new Interaction(date, objectType, timeOpened, timeClosed, location, reason);
    interactions.add(interaction);
  }

  //Testing
  println(data.getRowCount());
  println(interactions.size());
  println(dates.size());
  println(dates);
}

void draw() {
  background(255);

  float angle = 0;
  float angleGap = TWO_PI / dates.size();

  // Draw all seven branches
  for (int i = 0; i < dates.size(); i++) {

    float x = width/2 + 200 * sin(angle);
    float y = height/2 - 200 * cos(angle);

    // Check whether this is the selected date
    if (dates.get(i).equals(selectedDate)) {

      stroke(0);
      strokeWeight(4);

      float selectedX = width/2 + 400 * sin(angle);
      float selectedY = height/2 - 400 * cos(angle);

      line(width/2, height/2, selectedX, selectedY);
    } else {

      stroke(180);
      strokeWeight(1);

      line(width/2, height/2, x, y);
    }

    if (!dates.get(i).equals(selectedDate)) {

      // Date labels
      fill(0);
      textSize(15);
      strokeWeight(1);

      float labelX = x + 15 * sin(angle);
      float labelY = y - 15 * cos(angle);

      if (x > width/2 + 20) {
        textAlign(LEFT);
      } else if (x < width/2 - 20) {
        textAlign(RIGHT);
      } else {
        textAlign(CENTER);
      }

      text(dates.get(i), labelX, labelY);
    }

    angle = angle + angleGap;
  }

  // Centre of the branches
  stroke(0);
  fill(255);

  if (!selectedDate.equals("")) {
    strokeWeight(4);
  } else {
    strokeWeight(1);
  }
  ellipse(width/2, height/2, 30, 30);

  // Selected date information
  if (!selectedDate.equals("")) {

    // Find the angle of the selected branch
    float selectedAngle = 0;

    for (int i = 0; i < dates.indexOf(selectedDate); i++) {
      selectedAngle = selectedAngle + angleGap;
    }

    // Find the centre of the object layout
    float scatterX = width/2 + 300 * sin(selectedAngle);
    float scatterY = height/2 + 50 - 300 * cos(selectedAngle);

    // Work out which side of the screen the page is on
    boolean pageOnLeft = scatterX < width/2;

    // Find the centre of the page
    float pageX;

    if (pageOnLeft) {
      pageX = width/4;
    } else {
      pageX = width * 3/4;
    }

    // Draw the page background
    rectMode(CORNER);
    stroke(180);
    strokeWeight(1);
    fill(255, 225);

    if (pageOnLeft) {
      rect(30, 50, width/2 - 60, height - 100);
    } else {
      rect(width/2 + 30, 50, width/2 - 60, height - 100);
    }

    // Display the date and number of interactions
    fill(0);
    textAlign(CENTER);
    textSize(25);
    text(selectedDate, pageX, 105);

    textSize(14);
    text(dailyInteractions.size() + " interactions", pageX, 130);

    // Display the day's interactions
    for (int i = 0; i < dailyInteractions.size(); i++) {

      Interaction interaction = dailyInteractions.get(i);

      interaction.display();
    }
  }
}

void mousePressed() {

  if (!selectedDate.equals("")) {
    selectedDate = "";
    return;
  }

  float angle = 0;
  float angleGap = TWO_PI / dates.size();

  for (int i = 0; i < dates.size(); i++) {
    float x = width/2 + 200 * sin(angle);
    float y = height/2 - 200 * cos(angle);

    if (dist(mouseX, mouseY, x, y) < 35) {

      selectedDate = dates.get(i);
      dailyInteractions.clear();

      for (int j = 0; j < interactions.size(); j++) {
        Interaction interaction = interactions.get(j);

        if (interaction.date.equals(selectedDate)) {
          dailyInteractions.add(interaction);
        }
      }

      // Work out which side of the screen the page is on
      float scatterX = width/2 + 300 * sin(angle);
      boolean pageOnLeft = scatterX < width/2;

      // Calculate the starting position of the grid
      float startX;
      
      if (pageOnLeft) {
        startX = 30 + 45;
      } else {
        startX = width/2 + 30 + 45;
      }
      
      float startY = 190;
      
      // Work out how many columns and rows are needed
      int columns = 6;
      int rows = (dailyInteractions.size() + columns - 1) / columns;
      
      // Give every object its own grid position
      for (int j = 0; j < dailyInteractions.size(); j++) {
      
        Interaction interaction = dailyInteractions.get(j);
      
        int column = j % columns;
        int row = j / columns;
      
        interaction.objectX = startX + column * 90;
        interaction.objectY = startY + row * 100;
      }

      // Testing
      println(selectedDate);
      println(dailyInteractions.size());
    }

    angle = angle + angleGap;
  }
}
