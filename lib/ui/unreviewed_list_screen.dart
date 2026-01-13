import 'package:flutter/material.dart';
import '../domain/fossil.dart';
import '../domain/fossil_repository.dart';
import 'review_fossil_screen.dart';
import 'widgets/common_widgets.dart';

class UnreviewedListScreen extends StatelessWidget {
  final FossilRepository repo;
  const UnreviewedListScreen({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: StreamBuilder<List<Fossil>>(
            stream: repo.watchUnreviewed(),
            builder: (context, snapshot) {
              final fossils = snapshot.data ?? [];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  Text(
                    'Unreviewed (${fossils.length})',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.separated(
                      itemCount: fossils.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (_, i) {
                        final fossil = fossils[i];
                        return InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ReviewFossilScreen(repo: repo, fossil: fossil),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: const [
                                BoxShadow(
                                  blurRadius: 12,
                                  offset: Offset(0, 6),
                                  color: Color(0x14000000),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    fossil.imageUrls.first,
                                    width: 58,
                                    height: 58,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              fossil.name,
                                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          MatchBadge(percent: fossil.matchPercent),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        _shorten(fossil.aiDescription, 62),
                                        style: TextStyle(fontSize: 12, color: Colors.grey.shade700, height: 1.2),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

String _shorten(String s, int max) {
  if (s.length <= max) return s;
  return '${s.substring(0, max).trim()}…';
}
