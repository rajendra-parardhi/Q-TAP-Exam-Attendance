class WrongHallException implements Exception {
  final String message;
  final int actualHallId;
  final int currentHallId;
  final String htno;

  WrongHallException({
    required this.message,
    required this.actualHallId,
    required this.currentHallId,
    required this.htno,
  });
}