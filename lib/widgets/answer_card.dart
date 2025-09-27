import 'package:flutter/material.dart';

class AnswerCard extends StatelessWidget {
  final String option;
  final int index;
  final bool isSelected;
  final bool isCorrect;
  final bool isAnswered;
  final VoidCallback onTap;

  const AnswerCard({
    super.key,
    required this.option,
    required this.index,
    required this.isSelected,
    required this.isCorrect,
    required this.isAnswered,
    required this.onTap,
  });

  Color getBorderColor() {
    if (!isAnswered) return Colors.grey[300]!;
    if (isSelected && isCorrect) return Colors.green;
    if (isSelected && !isCorrect) return Colors.red;
    if (!isSelected && isCorrect) return Colors.green;
    return Colors.grey[300]!;
  }

  Color getBackgroundColor() {
    if (!isAnswered) return Colors.white;
    if (isSelected && isCorrect) return Colors.green.withOpacity(0.1);
    if (isSelected && !isCorrect) return Colors.red.withOpacity(0.1);
    if (!isSelected && isCorrect) return Colors.green.withOpacity(0.1);
    return Colors.white;
  }

  IconData? getIcon() {
    if (!isAnswered) return null;
    if (isSelected && isCorrect) return Icons.check_circle;
    if (isSelected && !isCorrect) return Icons.cancel;
    if (!isSelected && isCorrect) return Icons.check_circle;
    return null;
  }

  Color getIconColor() {
    if (isSelected && isCorrect) return Colors.green;
    if (isSelected && !isCorrect) return Colors.red;
    if (!isSelected && isCorrect) return Colors.green;
    return Colors.transparent;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: getBorderColor(),
          width: 2,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: getBackgroundColor(),
            shape: BoxShape.circle,
            border: Border.all(
              color: getBorderColor(),
              width: 2,
            ),
          ),
          child: Center(
            child: Text(
              String.fromCharCode(65 + index), // A, B, C, D
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isAnswered && (isSelected || isCorrect)
                    ? getIconColor()
                    : Colors.grey[600],
              ),
            ),
          ),
        ),
        title: Text(
          option,
          style: TextStyle(
            fontSize: 16,
            color: isAnswered && (isSelected || isCorrect)
                ? getIconColor()
                : Colors.black,
            fontWeight: isAnswered && (isSelected || isCorrect)
                ? FontWeight.bold
                : FontWeight.normal,
          ),
        ),
        trailing: Icon(
          getIcon(),
          color: getIconColor(),
        ),
        onTap: onTap,
      ),
    );
  }
}
