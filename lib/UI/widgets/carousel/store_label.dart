import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:komparo/UI/widgets/common/store_logo.dart';
import 'package:komparo/model/objects/enumerations/store.dart';

class StoreLabel extends StatelessWidget {
  final Store store;

  const StoreLabel({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.fromLTRB(6, 6, 12, 6),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.45),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black.withValues(alpha: 0.08)),
          ),
          child: StoreLogo(
            store: store,
            size: 28,
            textColor: const Color(0xFF1C1B1F),
          ),
        ),
      ),
    );
  }
}
