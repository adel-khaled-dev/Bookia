import 'package:bookia/core/styles/styles.dart';
import 'package:flutter/material.dart';

class ButtonContainer extends StatelessWidget {
  const ButtonContainer({
    super.key,
    required this.lebal,
    required this.colortext,
    required this.colorbord,
    required this.color,
    this.width = double.infinity,
    this.height = 56,
    this.borderRadius = const BorderRadius.all(Radius.circular(10)),
  });
  final String lebal;
  final Color colortext;
  final Color color;
  final Color colorbord;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: borderRadius,
        border: Border.all(color: colorbord),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            lebal,
            style: TextStyles.semitext.copyWith(
              color: colortext,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
