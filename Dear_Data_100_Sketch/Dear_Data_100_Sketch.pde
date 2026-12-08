//Variable, of type table, named 'data' that holds the contents of the csv file
Table data;

ArrayList<Interaction> interactions = new ArrayList<Interaction>();
ArrayList<String> dates = new ArrayList<String>();
ArrayList<Interaction> dailyInteractions = new ArrayList<Interaction>();

String selectedDate = "";

void setup() {

  size(1280, 720);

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

  if (selectedDate.equals("")) {

    stroke(0);
    fill(0);
    textSize(15);

    float angle = 0;
    float angleGap = TWO_PI / dates.size();

    for (int i = 0; i < dates.size(); i++) {

      float x = width/2 + 200 * sin(angle);
      float y = height/2 - 200 * cos(angle);

      line(width/2, height/2, x, y);

      //Date aligning - AI tools help.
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
      //

      angle = angle + angleGap;
    }

    fill(255);
    ellipse(width/2, height/2, 30, 30);
  } else {

    fill(0);
    textSize(30);
    textAlign(CENTER);
    text(selectedDate, width/2, 100);

    textSize(20);
    text("Interactions: " + dailyInteractions.size(), width/2, 150);

    float angle = 0;
    float angleGap = TWO_PI / dates.size();

    for (int i = 0; i < dates.indexOf(selectedDate); i++) {

      angle = angle + angleGap;
    }

    stroke(0);
    float x = width/2 + 300 * sin(angle);
    float y = height/2 + 50 - 300 * cos(angle);

    line(width/2, height/2, x, y);

    for (int i = 0; i < dailyInteractions.size(); i++) {

      Interaction interaction = dailyInteractions.get(i);

      fill(0);
      noStroke();
      ellipse(interaction.objectX, interaction.objectY, 12, 12);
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

      for (int j = 0; j < dailyInteractions.size(); j++) {

        Interaction interaction = dailyInteractions.get(j);

        float objectAngle = random(TWO_PI);
        float distance = random(40, 220);

        interaction.objectX = width/2 + 300 * sin(angle) + distance * cos(objectAngle);
        interaction.objectY = height/2 - 300 * cos(angle) + distance * sin(objectAngle);
      }

      //Testing
      println(selectedDate);
      println(dailyInteractions.size());
    }

    angle = angle + angleGap;
  }
}
