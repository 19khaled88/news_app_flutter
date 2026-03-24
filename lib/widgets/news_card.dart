import 'package:intl/intl.dart';
import 'package:new_app/modal/news_model.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:velocity_x/velocity_x.dart';

class NewsCard extends StatelessWidget {
  final NewsModel? news;
 

  const NewsCard({super.key, this.news});

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 120,
      // color: Vx.randomPrimaryColor,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      margin: const EdgeInsets.only(bottom: 8),
      
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.black.withOpacity(0.1),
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
                      news?.title.allWordsCapitilize() ?? 'No Title',
                      style: AppStyles.bold(AppColors.primaryText, size: 12),
                    ),
                    10.heightBox,
                    VxBox(
                          child: Text(
                            news?.category.capitalized ?? '',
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
              // Image section
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    news?.image ?? '',
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 80,
                        height: 80,
                        color: Colors.grey[300],
                        child: const Icon(Icons.image, color: Colors.grey),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 14, color: Colors.grey),
                    5.widthBox,
                    Text(
                      news != null
                          ? DateFormat(
                              'dd MMM yyyy',
                            ).format(DateTime.parse(news!.date))
                          : '', // Only date,
                      style: AppStyles.regular(Colors.grey[700], size: 12),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      Icons.favorite,
                      color: (news?.likesCount ?? 0) > 0
                          ? Colors.red
                          : Colors.grey,
                      size: 14,
                    ),
                    4.widthBox,
                    Text(
                      news?.likesCount.toString() ?? '0',
                      style: AppStyles.regular(Colors.grey[800], size: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
