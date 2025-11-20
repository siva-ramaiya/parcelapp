import 'package:flutter/material.dart';

import '../../../style/cus_color.dart';
class KitchenToggleButtons extends StatefulWidget {
  final ValueChanged<String> onToggle;

  const KitchenToggleButtons({
    super.key,
    required this.onToggle,
  });

  @override
  State<KitchenToggleButtons> createState() => _KitchenToggleButtonsState();
}

class _KitchenToggleButtonsState extends State<KitchenToggleButtons> {
  int _selectedIndex = 0;
  final List<String> _options = ['Workplace/Society', 'Travel'];

  @override
  Widget build(BuildContext context) {
    return Container( height: 40,
      margin: EdgeInsets.symmetric(
        horizontal:8,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: List.generate(_options.length, (index) {
          final isSelected = _selectedIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
                widget.onToggle(_options[index]);
              },
              child: Container(
                alignment: Alignment.center,
                height: 40,                padding: EdgeInsets.symmetric(
                vertical: 5 * 0.8,
                horizontal: 5,
              ),
                decoration: BoxDecoration(
                  color: isSelected ? Custom_Color.primaryColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  _options[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
