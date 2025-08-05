import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'counter_provider.g.dart';

// シンプルなカウンターの状態を管理するProvider
final counterProvider = StateProvider<int>((ref) => 0);

// より複雑な状態管理の例：カウンター履歴を保持するNotifier
@riverpod
class CounterHistory extends _$CounterHistory {
  @override
  List<int> build() {
    return [0];
  }

  void increment() {
    final currentValue = state.last;
    final newValue = currentValue + 1;
    state = [...state, newValue];
  }

  void decrement() {
    final currentValue = state.last;
    final newValue = currentValue - 1;
    state = [...state, newValue];
  }

  void reset() {
    state = [0];
  }

  int get currentValue => state.last;
  
  double get average {
    if (state.isEmpty) return 0;
    return state.reduce((a, b) => a + b) / state.length;
  }
}