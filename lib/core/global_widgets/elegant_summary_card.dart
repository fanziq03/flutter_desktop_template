import 'package:flutter/material.dart';

enum ElegantCardLayout { vertical, horizontal }

class ElegantSummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final IconData icon;
  final Color color;
  final bool isDark;
  final ElegantCardLayout layout;
  final Widget? trailing; // For trend pills etc

  const ElegantSummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.isDark,
    this.subtitle,
    this.layout = ElegantCardLayout.vertical,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    // COLOR LOGIC (Centralized)
    final Color bgTint = color.withOpacity(isDark ? 0.15 : 0.1);
    final Color borderColor = color.withOpacity(0.3);
    final Color iconBg = isDark ? color.withOpacity(0.2) : Colors.white;
    
    final Color textColor = isDark ? Colors.white : Colors.black87;
    final Color subTextColor = isDark ? Colors.white54 : Colors.black54;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgTint,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: layout == ElegantCardLayout.vertical 
          ? _buildVerticalLayout(iconBg, textColor, subTextColor)
          : _buildHorizontalLayout(iconBg, textColor, subTextColor),
    );
  }

  // LAYOUT A: Vertical (Growth Card Style)
  Widget _buildVerticalLayout(Color iconBg, Color textColor, Color subTextColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Icon
        _buildIcon(iconBg),
        
        const Spacer(),
        
        // Value
        Text(
          value,
          style: TextStyle(
            fontSize: 26, fontWeight: FontWeight.w900, color: color, height: 1.0,
          ),
        ),
        
        const SizedBox(height: 8),
        
        // Titles
        Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: textColor), maxLines: 1, overflow: TextOverflow.ellipsis),
        if (subtitle != null)
          Text(subtitle!, style: TextStyle(fontSize: 11, color: subTextColor), maxLines: 1, overflow: TextOverflow.ellipsis),
      ],
    );
  }

  // LAYOUT B: Horizontal (Dashboard Style)
  Widget _buildHorizontalLayout(Color iconBg, Color textColor, Color subTextColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildIcon(iconBg),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title, style: TextStyle(fontSize: 13, color: subTextColor)),
              const SizedBox(height: 4),
              Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 10),
          trailing!,
        ]
      ],
    );
  }

  Widget _buildIcon(Color iconBg) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: iconBg,
        shape: BoxShape.circle,
        boxShadow: isDark ? [] : [BoxShadow(color: color.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 3))]
      ),
      child: Icon(icon, color: color, size: 22),
    );
  }
}