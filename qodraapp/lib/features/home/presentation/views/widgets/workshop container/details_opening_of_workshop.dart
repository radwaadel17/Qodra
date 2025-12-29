import 'package:flutter/material.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/details_text.dart';

class DetailsAndOpeninigOfWorkshop extends StatelessWidget {
  const DetailsAndOpeninigOfWorkshop({
    super.key,
    this.onTap,
  });
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return DetalisText(
      mainAxisAlignment: MainAxisAlignment.start,
      onTap: onTap,
    );
  }
}
