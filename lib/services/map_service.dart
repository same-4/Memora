import '../models/memory_model.dart';

class MapService {

  static Map<String, int>
  calculatePlaces(
      List<MemoryModel> memories,
      ) {

    final Map<String, int> places = {};

    for (var memory in memories) {

      places.update(
        memory.location,
            (value) => value + 1,
        ifAbsent: () => 1,
      );
    }

    return places;
  }
}