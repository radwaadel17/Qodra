import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:qodraapp/core/functions/error_bar_function.dart';
import 'package:qodraapp/core/functions/show_success_dialog.dart';
import 'package:qodraapp/features/settings/presentation/manager/transfer%20workshop%20cubit/transfer_cubit.dart';
import 'package:qodraapp/features/settings/presentation/manager/transfer%20workshop%20cubit/transfer_states.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/workshop_transfer/workshop_transfer_body.dart';
import 'package:qodraapp/generated/l10n.dart';

class BlocConsumerTransferWorkshop extends StatelessWidget {
  const BlocConsumerTransferWorkshop({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TransferCubit, TransferState>(
      listener: (context, state) {
        if (state is TransferSuccess) {
          showSuccessDialog(context, accept: () {
            Navigator.pop(context);
            Navigator.pop(context);
          }, txt: S.of(context).transferAcceptedTxt);
        } else if (state is TransferFailure) {
          if (state.errorMessage == "workshop not found") {
            buildErrorBar(context, S.of(context).invalidWorkshopTxt);
          } else {
            buildErrorBar(context, state.errorMessage);
          }
        }
        else if (state is TransferLoading) {
          FocusScope.of(context).unfocus();
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
           dismissible: false,
            inAsyncCall: state is TransferLoading,
            child: const WorkShopTransferViewBody());
      },
    );
  }
}
