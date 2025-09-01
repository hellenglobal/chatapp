import 'dart:ui';

import 'package:flutter/material.dart';

class DustedMessage extends StatefulWidget {
  final String message;
  final bool initiallyDusted;

  const DustedMessage({
    super.key,
    required this.message,
    this.initiallyDusted = true,
  });

  @override
  State<DustedMessage> createState() => _DustedMessageState();
}

class _DustedMessageState extends State<DustedMessage> {
  late bool _isDusted;

  @override
  void initState() {
    super.initState();
    _isDusted = widget.initiallyDusted;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_isDusted) {
          setState(() {
            _isDusted = false;
          });
        }
      },
      child: Stack(
        children: [
          Text(
            widget.message,
            style: const TextStyle(fontSize: 16),
          ),
          if (_isDusted)
            Positioned.fill(
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: Container(
                    color: Colors.transparent,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
