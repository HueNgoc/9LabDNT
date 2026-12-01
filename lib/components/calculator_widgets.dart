import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class ReusableCard extends StatelessWidget {
  const ReusableCard({
    required this.child,
    this.selected = false,
    this.onTap,
    super.key,
  });

  final Widget child;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = Padding(padding: const EdgeInsets.all(16), child: child);
    return Material(
      color: selected ? selectedCardColor : cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: cardRadius,
        side: BorderSide(color: selected ? accentColor : Colors.transparent),
      ),
      clipBehavior: Clip.antiAlias,
      child: onTap == null
          ? content
          : Semantics(
              selected: selected,
              button: true,
              child: InkWell(onTap: onTap, child: content),
            ),
    );
  }
}

class IconContent extends StatelessWidget {
  const IconContent({required this.icon, required this.label, super.key});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 40),
        const SizedBox(height: 8),
        Text(label, style: Theme.of(context).textTheme.labelLarge),
      ],
    );
  }
}

class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    super.key,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon),
    );
  }
}

class BottomButton extends StatelessWidget {
  const BottomButton({required this.label, required this.onPressed, super.key});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: contentWidth),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onPressed,
                style: FilledButton.styleFrom(
                  backgroundColor: accentColor,
                  foregroundColor: const Color(0xFF160D18),
                  minimumSize: const Size(0, 56),
                  shape: RoundedRectangleBorder(borderRadius: cardRadius),
                  textStyle: const TextStyle(fontWeight: FontWeight.w800),
                ),
                child: Text(label),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
