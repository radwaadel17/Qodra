import 'package:flutter/material.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/workshop_transfer/workshop_transfer_body.dart';

class WorkShopTransferView extends StatelessWidget {
  const WorkShopTransferView({super.key});

  @override
  Widget build(BuildContext context) {
    return const  Scaffold(
        body: WorkShopTransferViewBody(),
    );
  }
}