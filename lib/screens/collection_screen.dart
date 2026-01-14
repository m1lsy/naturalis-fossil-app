import 'dart:ui';
import 'package:flutter/material.dart';
import '../models/fossil.dart';
import '../services/fossil_service.dart';
import 'review_panel.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key});

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  final FossilService _service = FossilService();
  final TextEditingController _searchController = TextEditingController();

  List<Fossil> _masterList = [];
  List<Fossil> _displayList = [];
  List<Fossil> _pendingItems = [];

  bool _showPanel = false;
  int _toggleIndex = 0;
  String? _selectedSort;
  final Set<String> _selectedTypes = {};
  bool _verifiedSelected = false;

  @override
  void initState() {
    super.initState();
    _pendingItems = _service.getPending();
    _masterList = _service.getAllApproved();
    _displayList = List.from(_masterList);
  }

  void _filterData() {
    String query = _searchController.text.toLowerCase();

    List<Fossil> source =
        _toggleIndex == 0 ? _service.getAllApproved() : _service.getMyCollection();

    setState(() {
      if (query.isEmpty) {
        _displayList = source;
      } else {
        _displayList = source.where((item) {
          return item.name.toLowerCase().contains(query) ||
              item.scientificName.toLowerCase().contains(query) ||
              item.finderName.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  void _onToggleChanged(int index) {
    setState(() {
      _toggleIndex = index;
    });
    _filterData();
  }

  void _showFilterModal() {
    final sortValue = _selectedSort;
    final typesValue = Set<String>.from(_selectedTypes);
    final verifiedValue = _verifiedSelected;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            void updateState(VoidCallback fn) {
              setState(fn);
              setModalState(fn);
            }

            var currentSort = sortValue ?? _selectedSort;
            var currentTypes = typesValue..addAll(_selectedTypes);
            var currentVerified = verifiedValue || _verifiedSelected;

            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      const Align(
                        alignment: Alignment.center,
                        child: Text(
                          "Filters",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const CircleAvatar(
                            radius: 16,
                            backgroundColor: Colors.black,
                            child: Icon(Icons.close, color: Colors.white, size: 18),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    "Sort by",
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _FilterPill(
                        label: "Newest first",
                        selected: currentSort == "Newest first",
                        onTap: () => updateState(() {
                          _selectedSort = "Newest first";
                        }),
                      ),
                      _FilterPill(
                        label: "Oldest first",
                        selected: currentSort == "Oldest first",
                        onTap: () => updateState(() {
                          _selectedSort = "Oldest first";
                        }),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    "Fossil type",
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _FilterPill(
                        label: "Mammals",
                        selected: currentTypes.contains("Mammals"),
                        onTap: () => updateState(() {
                          _selectedTypes.contains("Mammals")
                              ? _selectedTypes.remove("Mammals")
                              : _selectedTypes.add("Mammals");
                        }),
                      ),
                      _FilterPill(
                        label: "Marine mammals",
                        selected: currentTypes.contains("Marine mammals"),
                        onTap: () => updateState(() {
                          _selectedTypes.contains("Marine mammals")
                              ? _selectedTypes.remove("Marine mammals")
                              : _selectedTypes.add("Marine mammals");
                        }),
                      ),
                      _FilterPill(
                        label: "Human",
                        selected: currentTypes.contains("Human"),
                        onTap: () => updateState(() {
                          _selectedTypes.contains("Human")
                              ? _selectedTypes.remove("Human")
                              : _selectedTypes.add("Human");
                        }),
                      ),
                      _FilterPill(
                        label: "Shells",
                        selected: currentTypes.contains("Shells"),
                        onTap: () => updateState(() {
                          _selectedTypes.contains("Shells")
                              ? _selectedTypes.remove("Shells")
                              : _selectedTypes.add("Shells");
                        }),
                      ),
                      _FilterPill(
                        label: "Other",
                        selected: currentTypes.contains("Other"),
                        onTap: () => updateState(() {
                          _selectedTypes.contains("Other")
                              ? _selectedTypes.remove("Other")
                              : _selectedTypes.add("Other");
                        }),
                      ),
                      _FilterPill(
                        label: "Tools",
                        selected: currentTypes.contains("Tools"),
                        onTap: () => updateState(() {
                          _selectedTypes.contains("Tools")
                              ? _selectedTypes.remove("Tools")
                              : _selectedTypes.add("Tools");
                        }),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    "Verification status",
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _FilterPill(
                        label: "Verified by expert",
                        selected: currentVerified,
                        onTap: () => updateState(() {
                          _verifiedSelected = !_verifiedSelected;
                        }),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 120,
                        height: 44,
                        child: ElevatedButton(
                          onPressed: () => updateState(() {
                            _selectedSort = null;
                            _selectedTypes.clear();
                            _verifiedSelected = false;
                            Navigator.pop(context);
                          }),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            "Delete",
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      SizedBox(
                        width: 120,
                        height: 44,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6FC874),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            "Confirm",
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                _buildSearchBar(),
                _buildToggleSwitch(),
                _buildResultCount(),
                Expanded(child: _buildList()),
              ],
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              ignoring: !_showPanel,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 250),
                opacity: _showPanel ? 1 : 0,
                child: GestureDetector(
                  onTap: () => setState(() => _showPanel = false),
                  child: Container(
                    color: Colors.black.withOpacity(0.2),
                  ),
                ),
              ),
            ),
          ),
          AnimatedSlide(
            duration: const Duration(milliseconds: 320),
            curve: Curves.easeOutCubic,
            offset: _showPanel ? Offset.zero : const Offset(0, 1),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ReviewPanel(
                pendingItems: _pendingItems,
                onClose: () => setState(() => _showPanel = false),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => setState(() => _showPanel = true),
            child: const Icon(
              Icons.notifications_none,
              size: 24,
              color: Colors.black,
            ),
          ),
          const Icon(
            Icons.person_outline,
            size: 24,
            color: Colors.black,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Finds",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) => _filterData(),
                    decoration: InputDecoration(
                      hintText: "Search...",
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      suffixIcon: IconButton(
                        onPressed: _showFilterModal,
                        icon: const Icon(Icons.filter_alt_outlined, color: Colors.black),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildToggleSwitch() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      height: 40,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          _buildToggleButton("All Finds", 0),
          _buildToggleButton("My Collection", 1),
        ],
      ),
    );
  }

  Widget _buildToggleButton(String text, int index) {
    final isSelected = _toggleIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => _onToggleChanged(index),
        child: Container(
          margin: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
            boxShadow: isSelected
                ? [const BoxShadow(color: Colors.black12, blurRadius: 2)]
                : [],
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.black : Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultCount() {
    return Padding(
      padding: const EdgeInsets.only(left: 24, bottom: 10, right: 24),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          "${_displayList.length} results",
          style: const TextStyle(color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildList() {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      itemCount: _displayList.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final item = _displayList[index];
        return Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Container(
                        color: Color(item.colorSeed),
                        child: const Center(
                          child: Icon(Icons.image, size: 50, color: Colors.white54),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 12,
                      top: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x11000000),
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            )
                          ],
                        ),
                      child: Text(
                        item.dateSubmitted,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(5, 10, 5, 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 38,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                height: 1.0,
                              ),
                            ),
                            Text(
                              item.scientificName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.0,
                                color: Colors.grey[700],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 38,
                      height: 38,
                      decoration: const BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FilterPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  const _FilterPill({
    required this.label,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? Colors.black : Colors.white,
          border: Border.all(color: Colors.black, width: 1),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: selected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}
