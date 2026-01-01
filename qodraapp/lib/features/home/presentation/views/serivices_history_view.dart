import 'package:flutter/material.dart';
import 'package:qodraapp/features/home/domain/entities/lastest_services_entity.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/service%20history%20view%20body/service_history_view_body.dart';

class ServiceHistoryView extends StatelessWidget {
  const ServiceHistoryView({super.key, required this.sessionsList});
  final List<ServiceEntity> sessionsList;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ServiceHistoryViewBody(
        sessionsList: sessionsList,
      ),
    );
  }
}
