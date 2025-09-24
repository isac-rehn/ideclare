import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:i_declare/core/utility/appconstant.dart';
import 'package:i_declare/feature/user/controller/genared_card_controller.dart';
import 'package:i_declare/feature/user/presentation/widgets/genarate_card.dart';

class GenarateCardListview extends StatelessWidget {
  const GenarateCardListview({super.key});

  @override
  Widget build(BuildContext context) {
    final CardController controller = Get.put(CardController());

    return ListView.separated(
      separatorBuilder: (context, index) {
        return SizedBox(width: 16.w);
      },
      scrollDirection: Axis.horizontal,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: AppConstant.genrateCard.length,
      itemBuilder: (context, index) {
        var data = AppConstant.genrateCard[index];

        return Obx(() => GestureDetector(
              onTap: () {
                controller.selectCard(index, data);
              },
              child: GanarateCard(
                number: data,
                isSelected: controller.selectedIndex.value == index,
              ),
            ));
      },
    );
  }
}
