import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodraapp/core/services/secure_prefs.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/home/domain/entities/lastest_services_entity.dart';
import 'package:qodraapp/features/home/presentation/manager/latest_services_cubit.dart/latest_services_cubit.dart';
import 'package:qodraapp/features/home/presentation/manager/latest_services_cubit.dart/latest_servises_states.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/errors/fetch_data_error.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/errors/no_data_error_body.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/latest%20services%20container/latest_service_container.dart';
import 'package:qodraapp/generated/l10n.dart';

class BlocBuilderLatestServices extends StatefulWidget {
  const BlocBuilderLatestServices({super.key});

  @override
  State<BlocBuilderLatestServices> createState() => _BlocBuilderLatestServicesState();
}

class _BlocBuilderLatestServicesState extends State<BlocBuilderLatestServices> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LatestServicesCubit, LatesServicesInfoState>(
      builder: (context, state) {
        bool isLoading = false;
        List<ServiceEntity> sessionsList = [];
        if (state is LatesServicesLoading) {
          isLoading = true;
        } else if (state is LatesServicesError) {
          return FetchDataError(
            msg: state.message,
            onPressed: () {
              //BlocProvider.of<>(context)
            },
          );
        } else if (state is LatesServicesSucsess) {
          sessionsList = state.sessionsList;
          if (sessionsList.isEmpty) {
            return  NoDataErrorBody(dataName: S.of(context).LatestServices,);
          }
        }
        return LatestServices(isLoading: isLoading, sessionsList: sessionsList);
      },
    );
  }
    onPressed() async {
    String id = await SecurePrefs.getString(userIdSecureKey) ?? "";
    BlocProvider.of<LatestServicesCubit>(context).getLatestServicesInfo(userId: id);
  }
}
