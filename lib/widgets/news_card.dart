import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:velocity_x/velocity_x.dart';

class NewsCard extends StatelessWidget {
  const NewsCard({super.key});

  @override
  Widget build(BuildContext context) {
    var categoryList = [
      AppString.explore,
      AppString.entertainment,
      AppString.sports,
      AppString.politics,
      AppString.travel,
    ];

    return Container(
      // height: 120,
      // color: Vx.randomPrimaryColor,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade200,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Margot Robbie had a good reason to the birds"
                          .allWordsCapitilize(),
                      style: AppStyles.bold(AppColors.primaryText, size: 12),
                    ),
                    10.heightBox,
                    VxBox(
                          child: Text(
                            categoryList[0].capitalized,
                            style: AppStyles.regular(
                              const Color.fromARGB(255, 82, 81, 81),
                              size: 12,
                            ),
                          ),
                        )
                        .color(Colors.grey.shade400)
                        .padding(
                          const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 2,
                          ),
                        )
                        .roundedSM
                        .make(),
                  ],
                ),
              ),
              10.widthBox,
              Expanded(child: VxBox().black.size(80, 80).roundedSM.make()),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.access_time, size: 14, color: Colors.grey),
                  5.widthBox,
                  Text(
                    "20 April 25",
                    style: AppStyles.regular(Colors.grey, size: 12),
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.favorite, color: AppColors.white, size: 14),
                  4.widthBox,
                  Text(
                    "255",
                    style: AppStyles.regular(AppColors.white, size: 12),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
