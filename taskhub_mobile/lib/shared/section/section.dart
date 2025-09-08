import 'package:flutter/material.dart';
import 'package:taskhub_mobile/helpers/helpers.dart';

class Section extends StatefulWidget {
  final bool isIconContainer;
  final Icon? icon;
  final Widget child;

  const Section({
    this.isIconContainer = false,
    this.icon,
    required this.child,
    super.key,
  });

  @override
  State<Section> createState() => _SectionState();
}

class _SectionState extends State<Section> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(
          width: 0.5,
          color: ColorsSystem().getBorderSectionColor(context),
        ),
        borderRadius: BorderRadius.all(Radius.circular(10)),
        color: ColorsSystem().getBackgroundSectionColor(context),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          spacing: 10,
          children: [
            if (widget.isIconContainer == true)
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  color: Theme.of(context).cardColor,
                ),
                width: 40,
                height: 40,
                child: widget.icon,
              ),
            widget.child,
          ],
        ),
      ),
    );
  }
}
