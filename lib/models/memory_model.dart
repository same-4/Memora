import 'package:cloud_firestore/cloud_firestore.dart';

class MemoryModel {

  final String memoryId;
  final String userId;

  final String title;
  final String description;

  final String location;
  final String people;

  final double latitude;
  final double longitude;

  final DateTime date;

  final String imageUrl;

  MemoryModel({

    required this.memoryId,
    required this.userId,

    required this.title,
    required this.description,

    required this.location,
    required this.people,

    required this.latitude,
    required this.longitude,

    required this.date,

    required this.imageUrl,
  });

  factory MemoryModel.fromMap(
      Map<String, dynamic> map) {

    return MemoryModel(

      memoryId:
          map["memoryId"],

      userId:
          map["userId"],

      title:
          map["title"],

      description:
          map["description"],

      location:
          map["location"],
      people:
          map["people"] ?? '',

      latitude: (map["latitude"] ?? 0).toDouble(),
longitude: (map["longitude"] ?? 0).toDouble(),

            date: (() {
                final raw = map["date"];

                if (raw == null) return DateTime.now();

                if (raw is DateTime) return raw;

                if (raw is Timestamp) return raw.toDate();

                return DateTime.tryParse(raw.toString()) ?? DateTime.now();
            })(),

      imageUrl:
          map["imageUrl"],
    );
  }

  Map<String, dynamic> toMap() {

    return {

      "memoryId":
          memoryId,

      "userId":
          userId,

      "title":
          title,

      "description":
          description,

      "location":
          location,
      "people":
          people,

      "latitude":
          latitude,

      "longitude":
          longitude,

      "date":
          date.toIso8601String(),

      "imageUrl":
          imageUrl,
    };
  }
}