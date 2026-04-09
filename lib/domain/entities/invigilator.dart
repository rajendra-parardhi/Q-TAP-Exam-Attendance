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
  final int invigilationId;
  final int venueId;
  final String venueName;
  final String date;
  final String startTime;
  final String endTime;
  final List<String> qIds;
  final int hallId;
  final String hallName;
  final String floor;
  final int avgTime;
  final String invigilatorName;
  final String invigilatorQid;
  final String invigilatorEid;
  final List<String> examIds;

  const Invigilator({
    required this.invigilationId,
    required this.venueId,
    required this.venueName,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.qIds,
    required this.hallId,
    required this.hallName,
    required this.floor,
    required this.avgTime,
    required this.invigilatorName,
    required this.invigilatorQid,
    required this.invigilatorEid,
    required this.examIds,
  });

  factory Invigilator.fromJson(Map<String, dynamic> json) {
    return Invigilator(
      invigilationId: json['invigilation_id'] ?? 0,
      venueId: json['venue_id'] ?? 0,
      venueName: json['venue_name'] ?? '',
      date: json['date'] ?? '',
      startTime: json['start_time'] ?? '',
      endTime: json['end_time'] ?? '',
      qIds: List<String>.from(json['qids'] ?? []),
      hallId: json['hall_id'] ?? 0,
      hallName: json['hall_name'] ?? '',
      floor: json['floor'] ?? '',
      avgTime: json['avg_time'] ?? 10, // fallback if null
      invigilatorName: json['invigilator_name'] ?? '',
      invigilatorQid: json['invigilator_qid'] ?? '',
      invigilatorEid: json['invigilator_eid'] ?? '',
      examIds: List<String>.from(json['exam_id'] ?? []),
    );
  }

  static List<Invigilator> listFromJson(Map<String, dynamic> json) {
    final data = json['invigilatorInfo'] as List<dynamic>? ?? [];
    return data.map((e) => Invigilator.fromJson(e)).toList();
  }

  @override
  List<Object> get props => [
    invigilationId,
    venueId,
    venueName,
    date,
    startTime,
    endTime,
    qIds,
    hallId,
    hallName,
    floor,
    avgTime,
    invigilatorName,
    invigilatorQid,
    invigilatorEid,
    examIds,
  ];
}

/*class Invigilator extends Equatable {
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
}*/
