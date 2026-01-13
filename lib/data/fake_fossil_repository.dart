import 'dart:async';
import '../domain/fossil.dart';
import '../domain/fossil_repository.dart';

class FakeFossilRepository implements FossilRepository {
  final _controller = StreamController<List<Fossil>>.broadcast();
  final List<Fossil> _items = [
    const Fossil(
      id: '1',
      name: 'Ammonite',
      location: 'Zandvoort, NL',
      matchPercent: 67,
      imageUrls: [
        'https://upload.wikimedia.org/wikipedia/commons/7/78/Ammonite_section.JPG',
        'https://upload.wikimedia.org/wikipedia/commons/9/9e/Ammonite-fossil-25-45mm.jpg',
        'https://upload.wikimedia.org/wikipedia/commons/1/13/Ammonite_fossil_3.jpg',
      ],
      tags: ['Shape', 'Texture', 'Color'],
      aiDescription:
          'Ammonites were extinct marine cephalopods closely related to modern squids and octopuses. '
          'They lived in tightly coiled shells with distinct ribbed patterns. Their fossils are commonly found in sedimentary rock.',
    ),
    const Fossil(
      id: '2',
      name: 'Mammoth bone',
      location: 'Texel, NL',
      matchPercent: 93,
      imageUrls: [
        'https://upload.wikimedia.org/wikipedia/commons/7/73/Colby_Site_mammoth_bones.jpg',
      ],
      tags: ['Texture', 'Color'],
      aiDescription:
          'The AI suggests this is a large fossilized bone fragment with porous internal structure and mineral staining consistent with long-term burial.',
    ),
    const Fossil(
      id: '3',
      name: 'Ivory',
      location: 'Scheveningen, NL',
      matchPercent: 23,
      imageUrls: [
        'https://upload.wikimedia.org/wikipedia/commons/f/f9/PSM_V01_D225_Ivory_fossil.jpg',
      ],
      tags: ['Color'],
      aiDescription:
          'The AI confidence is low. The object has a smooth surface with light coloration; additional images and context are recommended.',
    ),
    
  ];

  FakeFossilRepository() {
    _emit();
  }

  void _emit() => _controller.add(List.unmodifiable(_items));

  @override
  Stream<List<Fossil>> watchUnreviewed() async* {
    // send current items immediately on subscribe
    yield List.unmodifiable(_items);
    // then keep streaming updates
    yield* _controller.stream;
  }

  @override
  Future<void> updateExpertDraft({
    required String fossilId,
    String? expertName,
    String? expertComments,
    String? correctedName,
  }) async {
    final idx = _items.indexWhere((f) => f.id == fossilId);
    if (idx == -1) return;

    final current = _items[idx];
    _items[idx] = current.copyWith(
      name: (correctedName != null && correctedName.trim().isNotEmpty) ? correctedName.trim() : current.name,
      expertName: expertName,
      expertComments: expertComments,
    );

    _emit();
  }

  @override
  Future<void> markReviewed({
    required String fossilId,
    String? expertName,
    String? expertComments,
    String? correctedName,
  }) async {
    // in real backend: set reviewed flag/status instead of removing
    _items.removeWhere((f) => f.id == fossilId);
    _emit();
  }

  void dispose() {
    _controller.close();
  }
}
