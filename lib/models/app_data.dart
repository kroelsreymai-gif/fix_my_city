class ReportData {
  final String title;
  final String location;
  final String category;
  final String description;
  final String status;
  final String date;

  ReportData({
    required this.title,
    required this.location,
    required this.category,
    required this.description,
    required this.status,
    required this.date,
  });
}

// ================= GLOBAL USER =================
String userName =
    "tozyy";

String userEmail =
    "tozyy@gmail.com";

int ecoPoints = 120;

// ================= REPORT STORAGE =================
List<ReportData> userReports = [];