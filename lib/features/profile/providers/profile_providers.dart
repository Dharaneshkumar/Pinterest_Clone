import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/board.dart';

final boardsProvider = Provider<List<Board>>((ref) {
  return [
    Board(
      id: 'b1',
      name: 'Interior Design',
      pinIds: ['1', '4', '8'],
      coverImageUrl: 'https://images.unsplash.com/photo-1540518614846-7eded433c457?q=80&w=400',
      createdAt: DateTime.now(),
    ),
    Board(
      id: 'b2',
      name: 'Travel Goals',
      pinIds: ['5', '7'],
      coverImageUrl: 'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?q=80&w=400',
      createdAt: DateTime.now(),
    ),
    Board(
      id: 'b3',
      name: 'Tech & Gadgets',
      pinIds: ['3', '6'],
      coverImageUrl: 'https://images.unsplash.com/photo-1519389950473-47ba0277781c?q=80&w=400',
      createdAt: DateTime.now(),
    ),
    Board(
      id: 'b4',
      name: 'Healthy Life',
      pinIds: ['7'],
      coverImageUrl: 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?q=80&w=400',
      createdAt: DateTime.now(),
    ),
  ];
});
