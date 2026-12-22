import 'package:agon/theme/agon_theme.dart';
import 'package:flutter/material.dart';

const agonFigureAsset = 'assets/images/agon_figure.png';

/// A silhueta da marca, tingida pela cor pedida (o PNG é só a máscara).
class AgonFigure extends StatelessWidget {
  const AgonFigure({super.key, this.size = 72, this.color});

  /// Altura da figura.
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      agonFigureAsset,
      height: size,
      color: color ?? context.palette.foreground,
      colorBlendMode: BlendMode.srcIn,
      excludeFromSemantics: true,
    );
  }
}

/// "seven." pequeno em laranja sobre "AGON" em Oswald, como no logo.
class AgonWordmark extends StatelessWidget {
  const AgonWordmark({super.key, this.size = 56});

  final double size;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Semantics(
      label: 'seven. AGON',
      excludeSemantics: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: size * 0.04),
            child: Text(
              'seven.',
              style: AgonTheme.display(
                size * 0.26,
                weight: 500,
              ).copyWith(color: p.accent, letterSpacing: size * 0.03),
            ),
          ),
          Text(
            'AGON',
            style: AgonTheme.display(
              size,
              weight: 700,
            ).copyWith(color: p.foreground, letterSpacing: size * 0.08),
          ),
        ],
      ),
    );
  }
}
