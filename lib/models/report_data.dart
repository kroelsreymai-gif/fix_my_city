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

List<ReportData> userReports = [];