import '../models/memory_model.dart';

class SearchService {

  static List<MemoryModel> search({

    required List<MemoryModel>
    memories,

    required String query,

  }) {

    return memories.where((memory) {

      return memory.title
          .toLowerCase()
          .contains(
        query.toLowerCase(),
      ) ||

          memory.location
              .toLowerCase()
              .contains(
            query.toLowerCase(),
          ) ||

          memory.description
              .toLowerCase()
              .contains(
            query.toLowerCase(),
          );

    }).toList();
  }
}