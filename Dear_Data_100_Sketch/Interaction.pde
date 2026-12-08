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

  //Constructor Method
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
  
  
}
