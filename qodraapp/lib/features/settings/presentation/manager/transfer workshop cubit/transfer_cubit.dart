import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodraapp/features/settings/domain/repos/setttings_repo.dart';
import 'package:qodraapp/features/settings/presentation/manager/transfer%20workshop%20cubit/transfer_states.dart';

class TransferCubit extends Cubit<TransferState> {
  TransferCubit(this.settingsRepo) : super(TransferInitial());
  final SetttingsRepo settingsRepo;

  Future<void> transferWorkshop(
      {required String token,
      required String code,
      required String reason}) async {
    emit(TransferLoading());
    final result = await settingsRepo.transferWorkshop(
        token: token, code: code, reason: reason);
    result.fold((failure) {
      emit(TransferFailure(errorMessage: failure.errorMessage));
    }, (r) {
      emit(TransferSuccess());
    });
  }
}
