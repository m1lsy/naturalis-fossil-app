class Fossil {
  final String id;

  // what the app currently thinks it is (AI/user)
  final String name;
  final String location;
  final int matchPercent;
  final List<String> imageUrls;
  final String aiDescription;
  final List<String> tags;

  // expert edits
  final String? expertName;
  final String? expertComments;

  const Fossil({
    required this.id,
    required this.name,
    required this.location,
    required this.matchPercent,
    required this.imageUrls,
    required this.aiDescription,
    required this.tags,
    this.expertName,
    this.expertComments,
  });

  Fossil copyWith({
    String? name,
    String? location,
    int? matchPercent,
    List<String>? imageUrls,
    String? aiDescription,
    List<String>? tags,
    String? expertName,
    String? expertComments,
  }) {
    return Fossil(
      id: id,
      name: name ?? this.name,
      location: location ?? this.location,
      matchPercent: matchPercent ?? this.matchPercent,
      imageUrls: imageUrls ?? this.imageUrls,
      aiDescription: aiDescription ?? this.aiDescription,
      tags: tags ?? this.tags,
      expertName: expertName ?? this.expertName,
      expertComments: expertComments ?? this.expertComments,
    );
  }
}
