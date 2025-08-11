import 'package:cellphone_validator/cellphone_validator.dart';
import 'package:flutter/material.dart';

class PhoneInputCard extends StatelessWidget {
  final PhoneValidator phoneValidator;

  const PhoneInputCard({
    super.key,
    required this.phoneValidator,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Card(
        elevation: 8,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: PhoneAutoDetectView(
            phoneValidator: phoneValidator,
            fullPhoneNumber: '',
          ),
        ),
      ),
    );
  }
}