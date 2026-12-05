//Variable, of type table, named 'data' that holds the contents of the csv file
Table data;

ArrayList<Interaction> interactions = new ArrayList<Interaction>();
ArrayList<String> dates = new ArrayList<String>();

void setup() {
  data = loadTable("Dear Data 100.csv", "header");

  for (int i=0; i < data.getRowCount(); i++) {
    TableRow row = data.getRow(i);

    String date = row.getString("Date");
    //If this date is NOT already in the ArrayList, add it.
    if (!dates.contains(date)){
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
