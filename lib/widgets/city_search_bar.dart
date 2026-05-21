import 'package:flutter/material.dart';

class CitySearchBar extends StatefulWidget {
  const CitySearchBar({
    super.key,
    required this.onSubmitted,
    this.hintText = 'Search city',
  });

  final ValueChanged<String> onSubmitted;
  final String hintText;

  @override
  State<CitySearchBar> createState() => _CitySearchBarState();
}

class _CitySearchBarState extends State<CitySearchBar> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.search,
      onSubmitted: _submit,
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: IconButton(
          tooltip: 'Search',
          onPressed: () => _submit(_controller.text),
          icon: const Icon(Icons.arrow_forward_rounded),
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surface.withValues(alpha: 0.88),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  void _submit(String value) {
    final city = value.trim();
    if (city.isNotEmpty) {
      widget.onSubmitted(city);
    }
  }
}
