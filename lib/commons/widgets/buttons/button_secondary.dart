import 'package:flutter/material.dart';
import 'package:flutter_widgets_ui/commons/cores_padrao_ui.dart';
import 'package:flutter_widgets_ui/commons/widgets/buttons/button_default.dart';

class ButtonSecondary extends StatelessWidget {
  final String textoBotao;
  final Function funcaoBotao;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderWidth;
  final Color? textColor;
  final double? borderRadius;
  final double? tamanhoLentra;
  final bool loading;

  const ButtonSecondary({
    super.key,
    required this.textoBotao,
    required this.funcaoBotao,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth,
    this.textColor,
    this.borderRadius,
    this.tamanhoLentra,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonDefault(
      textoBotao: textoBotao,
      funcaoBotao: funcaoBotao,
      backgroundColor: backgroundColor ?? Colors.transparent,
      borderColor: borderColor ?? CoresPadraoUi.primary,
      borderWidth: borderWidth ?? 1,
      textColor: textColor ?? CoresPadraoUi.primary,
      borderRadius: borderRadius,
      tamanhoLentra: tamanhoLentra,
      loading: loading,
    );
  }
}
