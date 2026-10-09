import 'package:flutter/material.dart';
import 'package:wanriteyo/screens/constants.dart';


class IngredientsWidget extends StatefulWidget {
  final bool isDarkMode;
  final List ingredients;

  const IngredientsWidget({
    super.key,
    required this.isDarkMode,
    required this.ingredients,
  });

  @override
  State<IngredientsWidget> createState() => _IngredientsWidgetState();
}

class _IngredientsWidgetState extends State<IngredientsWidget> {
  final Set<int> _checkedIngredients = {};

  @override
  void didUpdateWidget(covariant IngredientsWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.ingredients, widget.ingredients)) {
      _checkedIngredients.clear();
    }
  }

  bool get _allIngredientsChecked =>
      widget.ingredients.isNotEmpty &&
      _checkedIngredients.length == widget.ingredients.length;

  void _toggleIngredient(int index, bool? checked) {
    setState(() {
      if (checked ?? false) {
        _checkedIngredients.add(index);
      } else {
        _checkedIngredients.remove(index);
      }
    });
  }

  void _toggleAllIngredients() {
    setState(() {
      if (_allIngredientsChecked) {
        _checkedIngredients.clear();
      } else {
        _checkedIngredients.addAll(
          List<int>.generate(widget.ingredients.length, (index) => index),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.ingredients.isEmpty) {
      return Text(
        'Aucun ingrédient renseigné.',
        style: TextStyle(
          color: widget.isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${_checkedIngredients.length}/${widget.ingredients.length} cochés',
                style: TextStyle(
                  fontSize: 12,
                  color: widget.isDarkMode
                      ? Colors.grey.shade400
                      : Colors.grey.shade600,
                ),
              ),
            ),
            TextButton.icon(
              onPressed: _toggleAllIngredients,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                minimumSize: Size.zero,
              ),
              icon: Icon(
                _allIngredientsChecked ? Icons.refresh_rounded : Icons.checklist_rounded,
                size: 16,
                color: primaryColor,
              ),
              label: Text(
                _allIngredientsChecked ? 'Tout réinitialiser' : 'Tout cocher',
                style: const TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.ingredients.length,
          separatorBuilder: (context, index) => Divider(
            height: 1,
            indent: 48,
            color: widget.isDarkMode
                ? Colors.grey.shade800
                : Colors.grey.shade200,
          ),
          itemBuilder: (context, index) {
            final ingredient = widget.ingredients[index];
            final isChecked = _checkedIngredients.contains(index);

            return CheckboxListTile(
              value: isChecked,
              onChanged: (checked) => _toggleIngredient(index, checked),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
              visualDensity: const VisualDensity(vertical: -2),
              activeColor: primaryColor,
              title: Text(
                ingredient.nom,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isChecked
                      ? (widget.isDarkMode
                          ? Colors.grey.shade500
                          : Colors.grey.shade600)
                      : (widget.isDarkMode ? Colors.white : Colors.black87),
                  decoration: isChecked ? TextDecoration.lineThrough : null,
                ),
              ),
              subtitle: Text(
                ingredient.quantite,
                style: TextStyle(
                  color: widget.isDarkMode
                      ? Colors.grey.shade400
                      : Colors.grey.shade600,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
