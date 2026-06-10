import 'package:flutter/material.dart';
import 'otp_box.dart';

class OtpField extends StatefulWidget {
  final Function(String code)? onChanged;

  const OtpField({
    super.key,
    this.onChanged,
  });

  @override
  State<OtpField> createState() => _OtpFieldState();
}

class _OtpFieldState extends State<OtpField> {
  final controllers = List.generate(5, (_) => TextEditingController());
  final focusNodes = List.generate(5, (_) => FocusNode());

  @override
  void dispose() {
    for (var c in controllers) {c.dispose();}
    for (var f in focusNodes) {f.dispose();}
    super.dispose();
  }

  String get code => controllers.map((e) => e.text).join();
  void _notifyParent() {
    if (widget.onChanged != null) {
      widget.onChanged!(code);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(5, (index) {
        return OtpBox(
          controller: controllers[index],
          focusNode: focusNodes[index],
          nextFocus: index < 4 ? focusNodes[index + 1] : null,
            onChanged: (_) {
            _notifyParent(); 
          },
        );
      }),
    );
  }
}