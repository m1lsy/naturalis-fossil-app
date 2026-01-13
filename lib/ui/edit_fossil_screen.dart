import 'package:flutter/material.dart';
import '../domain/fossil.dart';
import '../domain/fossil_repository.dart';
import 'widgets/common_widgets.dart';

class EditFossilScreen extends StatefulWidget {
  final FossilRepository repo;
  final Fossil fossil;

  const EditFossilScreen({super.key, required this.repo, required this.fossil});

  @override
  State<EditFossilScreen> createState() => _EditFossilScreenState();
}

class _EditFossilScreenState extends State<EditFossilScreen> {
  late final TextEditingController _name;
  late final TextEditingController _comments;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.fossil.expertName ?? widget.fossil.name);
    _comments = TextEditingController(text: widget.fossil.expertComments ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _comments.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    final correctedName = _name.text.trim();
    final comments = _comments.text.trim();

    await widget.repo.updateExpertDraft(
      fossilId: widget.fossil.id,
      correctedName: correctedName,
      expertName: correctedName,
      expertComments: comments,
    );

    final updated = widget.fossil.copyWith(
      name: correctedName.isEmpty ? widget.fossil.name : correctedName,
      expertName: correctedName.isEmpty ? widget.fossil.expertName : correctedName,
      expertComments: comments,
    );

    if (!mounted) return;
    Navigator.of(context).pop(updated);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(
            children: [
              Row(
                children: [
                  CircleIconButton(icon: Icons.arrow_back, onTap: () => Navigator.of(context).pop()),
                  const Spacer(),
                ],
              ),
              const SizedBox(height: 12),

              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: AspectRatio(
                  aspectRatio: 16 / 11,
                  child: Image.network(widget.fossil.imageUrls.first, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 18),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Name of fossil',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey.shade800),
                ),
              ),
              const SizedBox(height: 8),
              SoftTextField(controller: _name, hint: 'Input name here'),
              const SizedBox(height: 16),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Additional comments',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey.shade800),
                ),
              ),
              const SizedBox(height: 8),
              SoftTextField(controller: _comments, hint: 'Input comments here', maxLines: 6),

              const Spacer(),
              PrimaryButton(label: 'Confirm', onTap: _confirm),
            ],
          ),
        ),
      ),
    );
  }
}
