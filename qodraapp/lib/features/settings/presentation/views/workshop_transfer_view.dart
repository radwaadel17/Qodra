import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodraapp/core/services/service_locator.dart';
import 'package:qodraapp/features/settings/data/repos/settings_repo_imp.dart';
import 'package:qodraapp/features/settings/presentation/manager/transfer%20workshop%20cubit/transfer_cubit.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/workshop_transfer/bloc_consumer_transfer_workshop.dart';

class WorkShopTransferView extends StatelessWidget {
  const WorkShopTransferView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
              create: (context) => TransferCubit(getIt<SettingsRepoImp>())),
        ],
        child: const  Scaffold(
          body: BlocConsumerTransferWorkshop(),
        ),
      ),
    );
  }
}

