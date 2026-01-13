import 'package:flutter/material.dart';
import '../domain/fossil.dart';
import '../domain/fossil_repository.dart';
import 'edit_fossil_screen.dart';
import 'confirmation_screen.dart';
import 'widgets/common_widgets.dart';

class ReviewFossilScreen extends StatefulWidget {
  final FossilRepository repo;
  final Fossil fossil;
  const ReviewFossilScreen({super.key, required this.repo, required this.fossil});

  @override
  State<ReviewFossilScreen> createState() => _ReviewFossilScreenState();
}

class _ReviewFossilScreenState extends State<ReviewFossilScreen> {
  late Fossil _fossil;
  final PageController _page = PageController();
  int _pageIndex = 0;

  @override
  void initState() {
    super.initState();
    _fossil = widget.fossil;
  }

  Future<void> _edit() async {
    final updated = await Navigator.of(context).push<Fossil>(
      MaterialPageRoute(builder: (_) => EditFossilScreen(repo: widget.repo, fossil: _fossil)),
    );
    if (updated == null) return;
    setState(() => _fossil = updated);
  }

  Future<void> _confirm() async {
    await widget.repo.markReviewed(
      fossilId: _fossil.id,
      correctedName: _fossil.expertName ?? _fossil.name,
      expertName: _fossil.expertName,
      expertComments: _fossil.expertComments,
    );

    if (!mounted) return;
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => ConfirmationScreen(fossil: _fossil)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(
            children: [
              Row(
                children: [
                  CircleIconButton(
                    icon: Icons.arrow_back,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                  const Spacer(),
                  CircleIconButton(icon: Icons.more_horiz, onTap: () {}),
                ],
              ),
              const SizedBox(height: 12),

              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: AspectRatio(
                  aspectRatio: 16 / 11,
                  child: Stack(
                    children: [
                      PageView.builder(
                        controller: _page,
                        itemCount: _fossil.imageUrls.length,
                        onPageChanged: (i) => setState(() => _pageIndex = i),
                        itemBuilder: (_, i) => Image.network(_fossil.imageUrls[i], fit: BoxFit.cover),
                      ),
                      Positioned(
                        right: 10,
                        top: 10,
                        child: CircleIconButton(icon: Icons.open_in_full, onTap: () {}),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Dots(count: _fossil.imageUrls.length, index: _pageIndex),
              const SizedBox(height: 10),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  _fossil.name,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  _fossil.location,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                ),
              ),
              const SizedBox(height: 14),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'User identification',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey.shade800),
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _fossil.tags.map((t) => ChipPill(label: t)).toList(),
                ),
              ),
              const SizedBox(height: 14),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'AI review results',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey.shade800),
                ),
              ),
              const SizedBox(height: 8),

              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    _fossil.aiDescription,
                    style: TextStyle(fontSize: 13, height: 1.35, color: Colors.grey.shade800),
                  ),
                ),
              ),

              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: PrimaryButton(label: 'Confirm', onTap: _confirm)),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 96,
                    child: SecondaryButton(
                      label: 'Edit',
                      onTap: _edit,
                      background: Colors.black,
                      foreground: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
