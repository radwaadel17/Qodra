import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodraapp/features/home/domain/entities/lastest_services_entity.dart';
import 'package:qodraapp/features/home/presentation/manager/latest_services_cubit.dart/latest_services_cubit.dart';
import 'package:qodraapp/features/home/presentation/manager/latest_services_cubit.dart/latest_servises_states.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/errors/fetch_data_error.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/errors/no_data_error_body.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/latest%20services%20container/latest_service_container.dart';

class BlocBuilderLatestServices extends StatelessWidget {
  const BlocBuilderLatestServices({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LatestServicesCubit, LatesServicesInfoState>(
      builder: (context, state) {
        bool isLoading = false;
        List<LastServisesEntity> sessionsList = [];
        if (state is LatesServicesLoading) {
          isLoading = true;
        } else if (state is LatesServicesError) {
          return FetchDataError(
            msg: state.message,
          );
        } else if (state is LatesServicesSucsess) {
          sessionsList = state.sessionsList;
          if (sessionsList.isEmpty) {
            return const NoDataErrorBody();
          }
        }
        return LatestServices(isLoading: isLoading, sessionsList: sessionsList);
      },
    );
  }
}
