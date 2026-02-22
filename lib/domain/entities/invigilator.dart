// import 'package:equatable/equatable.dart';
//
// class Invigilator extends Equatable {
//   final String invigilatorName;
//   final String invigilatorQid;
//   final String hallName;
//   final String floor;
//   final String venueName;
//   final String date;
//   final String startTime;
//   final String endTime;
//
//   const Invigilator({
//     required this.invigilatorName,
//     required this.invigilatorQid,
//     required this.hallName,
//     required this.floor,
//     required this.venueName,
//     required this.date,
//     required this.startTime,
//     required this.endTime,
//   });
//
//   factory Invigilator.fromJson(Map<String, dynamic> json) {
//     return Invigilator(
//       invigilatorName: json['invigilator_name'] ?? '',
//       invigilatorQid: json['invigilator_qid'] ?? '',
//       hallName: json['hall_name'] ?? '',
//       floor: json['floor'] ?? '',
//       venueName: json['venue_name'] ?? '',
//       date: json['date'] ?? '',
//       startTime: json['start_time'] ?? '',
//       endTime: json['end_time'] ?? '',
//     );
//   }
//
//   @override
//   List<Object> get props => [
//     invigilatorName,
//     invigilatorQid,
//     hallName,
//     floor,
//     venueName,
//     date, startTime, endTime];
// }

import 'package:equatable/equatable.dart';

class Invigilator extends Equatable {
  final String invigilatorName;
  final String invigilatorQid;
  final String invigilatorEid;
  final String hallName;
  final int hallId;
  final String floor;
  final String venueName;
  final String date;
  final String startTime;
  final String endTime;
  final int avgTime;

  const Invigilator({
    required this.invigilatorName,
    required this.invigilatorQid,
    required this.invigilatorEid,
    required this.hallName,
    required this.hallId,
    required this.floor,
    required this.venueName,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.avgTime,
  });

  factory Invigilator.fromJson(Map<String, dynamic> json) {
    return Invigilator(
      invigilatorName: json['invigilator_name'] ?? '',
      invigilatorQid: json['invigilator_qid'] ?? '',
      invigilatorEid: json['invigilator_eid'] ?? '',
      hallName: json['hall_name'] ?? '',
      hallId: json['hall_id'] ?? 0,
      floor: json['floor'] ?? '',
      venueName: json['venue_name'] ?? '',
      date: json['date'] ?? '',
      startTime: json['start_time'] ?? '',
      endTime: json['end_time'] ?? '',
      avgTime: json['avg_time'] ?? 10,
    );
  }

  @override
  List<Object> get props => [
    invigilatorName,
    invigilatorQid,
    hallName,
    hallId,
    floor,
    venueName,
    date,
    startTime,
    endTime,
  ];
}
