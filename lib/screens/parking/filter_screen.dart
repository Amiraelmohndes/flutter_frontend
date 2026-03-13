// lib/screens/filter/filter_screen.dart
import 'package:flutter/material.dart';

class FilterPage extends StatefulWidget {
  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  RangeValues _priceRange = const RangeValues(4, 28);
  double _distance = 2.5;
  String _sortBy = 'Distance';
  String _parkingType = 'Covered';

  final List<String> _sortOptions = ['Distance', 'Price', 'Rating'];
  final List<Map<String, dynamic>> _parkingTypes = [
    {'label': 'Covered', 'icon': Icons.garage_outlined},
    {'label': 'Uncovered', 'icon': Icons.wb_sunny_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1117),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLocation(),
                    const SizedBox(height: 28),
                    _buildPriceRange(),
                    const SizedBox(height: 28),
                    _buildDistance(),
                    const SizedBox(height: 28),
                    _buildSortBy(),
                    const SizedBox(height: 28),
                    _buildParkingType(),
                  ],
                ),
              ),
            ),
            _buildApplyButton(),
          ],
        ),
      ),
    );
  }

  // ── Top bar ────────────────────────────────────────────────
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1D27),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFF2A2D3E)),
              ),
              child: const Icon(Icons.close_rounded, color: Colors.white, size: 18),
            ),
          ),
          const Text(
            'Filter',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                _priceRange = const RangeValues(4, 28);
                _distance = 2.5;
                _sortBy = 'Distance';
                _parkingType = 'Covered';
              });
            },
            child: const Text(
              'Reset',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF5B6BFF)),
            ),
          ),
        ],
      ),
    );
  }

  // ── Section label ──────────────────────────────────────────
  Widget _label(String text) => Text(
        text,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white),
      );

  // ── Location ───────────────────────────────────────────────
  Widget _buildLocation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Location'),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFF1E2132),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF2A2D3E)),
          ),
          child: Row(
            children: const [
              Icon(Icons.location_on_outlined, color: Color(0xFF8B90A8), size: 20),
              SizedBox(width: 10),
              Text(
                'Downtown, San Francisco',
                style: TextStyle(fontSize: 14, color: Color(0xFF8B90A8)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Price Range ────────────────────────────────────────────
  Widget _buildPriceRange() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _label('Price Range'),
            Text(
              '\$${_priceRange.start.round()}-\$${_priceRange.end.round()}/hr',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF5B6BFF)),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 4,
            activeTrackColor: const Color(0xFF5B6BFF),
            inactiveTrackColor: const Color(0xFF2A2D3E),
            thumbColor: Colors.white,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
            overlayColor: const Color(0xFF5B6BFF).withOpacity(0.2),
            rangeThumbShape: const RoundRangeSliderThumbShape(enabledThumbRadius: 10),
          ),
          child: RangeSlider(
            values: _priceRange,
            min: 0,
            max: 50,
            onChanged: (v) => setState(() => _priceRange = v),
          ),
        ),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('\$0', style: TextStyle(fontSize: 11, color: Color(0xFF8B90A8))),
            Text('\$50+', style: TextStyle(fontSize: 11, color: Color(0xFF8B90A8))),
          ],
        ),
      ],
    );
  }

  // ── Distance ───────────────────────────────────────────────
  Widget _buildDistance() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _label('Distance'),
            Text(
              '< ${_distance.toStringAsFixed(1)} km',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF5B6BFF)),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 4,
            activeTrackColor: const Color(0xFF5B6BFF),
            inactiveTrackColor: const Color(0xFF2A2D3E),
            thumbColor: Colors.white,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
            overlayColor: const Color(0xFF5B6BFF).withOpacity(0.2),
          ),
          child: Slider(
            value: _distance,
            min: 0,
            max: 10,
            onChanged: (v) => setState(() => _distance = v),
          ),
        ),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('0km', style: TextStyle(fontSize: 11, color: Color(0xFF8B90A8))),
            Text('10km', style: TextStyle(fontSize: 11, color: Color(0xFF8B90A8))),
          ],
        ),
      ],
    );
  }

  // ── Sort By ────────────────────────────────────────────────
  Widget _buildSortBy() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Sort by'),
        const SizedBox(height: 12),
        Row(
          children: _sortOptions.map((option) {
            final isSelected = _sortBy == option;
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: GestureDetector(
                onTap: () => setState(() => _sortBy = option),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF5B6BFF) : const Color(0xFF1E2132),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: isSelected ? const Color(0xFF5B6BFF) : const Color(0xFF2A2D3E),
                    ),
                  ),
                  child: Text(
                    option,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : const Color(0xFF8B90A8),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ── Parking Type ───────────────────────────────────────────
  Widget _buildParkingType() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Parking Type'),
        const SizedBox(height: 12),
        Row(
          children: _parkingTypes.map((type) {
            final isSelected = _parkingType == type['label'];
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: type == _parkingTypes.last ? 0 : 12),
                child: GestureDetector(
                  onTap: () => setState(() => _parkingType = type['label']),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF5B6BFF).withOpacity(0.1)
                          : const Color(0xFF1E2132),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF5B6BFF)
                            : const Color(0xFF2A2D3E),
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        Stack(
                          alignment: Alignment.topRight,
                          children: [
                            Icon(
                              type['icon'] as IconData,
                              color: isSelected ? const Color(0xFF5B6BFF) : const Color(0xFF8B90A8),
                              size: 32,
                            ),
                            if (isSelected)
                              Positioned(
                                top: -4,
                                right: -4,
                                child: Container(
                                  width: 18, height: 18,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF5B6BFF),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.check, color: Colors.white, size: 11),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          type['label'] as String,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? const Color(0xFF5B6BFF) : const Color(0xFF8B90A8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ── Apply Button ───────────────────────────────────────────
  Widget _buildApplyButton() {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 16, 20, MediaQuery.of(context).padding.bottom + 16),
      decoration: const BoxDecoration(
        color: Color(0xFF0F1117),
        border: Border(top: BorderSide(color: Color(0xFF1E2132))),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF5B6BFF),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 0,
          ),
          child: const Text(
            'Apply Filter',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}