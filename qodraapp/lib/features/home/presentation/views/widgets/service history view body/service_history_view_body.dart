import 'package:flutter/material.dart';
import 'package:qodraapp/core/widgets/custom_app_bar.dart';
import 'package:qodraapp/features/home/domain/entities/service_entity.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/service%20history%20view%20body/service_history_item.dart';
import 'package:qodraapp/generated/l10n.dart';

class ServiceHistoryViewBody extends StatelessWidget {
  const ServiceHistoryViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          CustomAppBar(
            txt: S.of(context).ServiceHistory,
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListView.builder(
            reverse: true,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: 2,
            itemBuilder: (context, index) {
              return ServiceHistoryItem(
                  serviceNum: index + 1,
                  serviceEntity: ServiceEntity(
                    carName: 'تويوتا كورولا',
                    title: 'تغيير زيت المحرك + فحص الفلاتر',
                    changeOil: true,
                    oilType: '5W-30 Synthetic',
                    kilometers: '65000 كم',
                    dateOfService: '15/9/202',
                    price: 350,
                  ));
            },
          ),
        ],
      ),
    );
  }
}
