import 'package:flutter/material.dart';

import '../models/memory_model.dart';
import '../services/memory_service.dart';

class MemoryProvider extends ChangeNotifier {
  final MemoryService _memoryService = MemoryService();

  List<MemoryModel> _memories = [];

  List<MemoryModel> get memories => _memories;

  Future<void> loadMemories(String uid) async {
    _memoryService.getMemories(uid).listen((event) {
      _memories = event;
      notifyListeners();
    });
  }

  Future<void> addMemory(
    MemoryModel memory,
  ) async {
    await _memoryService.createMemory(memory);

    final index = _memories.indexWhere(
      (m) => m.memoryId == memory.memoryId,
    );

    if (index == -1) {
      _memories.add(memory);
    } else {
      _memories[index] = memory;
    }

    notifyListeners();
  }

  Future<void> updateMemory(
    MemoryModel memory,
  ) async {
    await _memoryService.updateMemory(memory);

    final index = _memories.indexWhere(
      (m) => m.memoryId == memory.memoryId,
    );

    if (index != -1) {
      _memories[index] = memory;
    }

    notifyListeners();
  }

  Future<void> deleteMemory(
    String memoryId,
  ) async {
    await _memoryService.deleteMemory(memoryId);

    _memories.removeWhere(
      (memory) => memory.memoryId == memoryId,
    );

    notifyListeners();
  }
}