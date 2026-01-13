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
        'https://images.unsplash.com/photo-1526318472351-c75fcf070305?auto=format&fit=crop&w=1200&q=80',
        'https://images.unsplash.com/photo-1526318472351-c75fcf070305?auto=format&fit=crop&w=1200&q=80',
        'https://images.unsplash.com/photo-1526318472351-c75fcf070305?auto=format&fit=crop&w=1200&q=80',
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
        'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?auto=format&fit=crop&w=1200&q=80',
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
        'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=1200&q=80',
      ],
      tags: ['Color'],
      aiDescription:
          'The AI confidence is low. The object has a smooth surface with light coloration; additional images and context are recommended.',
    ),
    const Fossil(
      id: '4',
      name: 'Sheep/goat jaw',
      location: 'Noordwijk, NL',
      matchPercent: 88,
      imageUrls: [
        'https://images.unsplash.com/photo-1558980394-0c5d29b9b3a5?auto=format&fit=crop&w=1200&q=80',
      ],
      tags: ['Shape', 'Texture'],
      aiDescription:
          'The AI suggests this is a jaw fragment with visible tooth sockets and curvature consistent with small ruminants.',
    ),
  ];

  FakeFossilRepository() {
    _emit();
  }

  void _emit() => _controller.add(List.unmodifiable(_items));

  @override
  Stream<List<Fossil>> watchUnreviewed() => _controller.stream;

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
