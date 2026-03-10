import 'package:velocity_x/velocity_x.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final String? image;
  const CategoryItem({super.key, required this.title, this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      padding: const EdgeInsets.all(8),
      alignment: Alignment.bottomLeft,
      decoration: BoxDecoration(
        color: Vx.randomPrimaryColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          // 1. background image
          Positioned.fill(
            child: image != null && image!.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: image!,
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        Container(color: Colors.grey[300]),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.broken_image),
                  )
                : Container(color: Vx.randomPrimaryColor),
          ),

          // 2. Gradient Overlay (for text readability)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                ),
              ),
            ),
          ),

          // 3. Title text
          Positioned(
            bottom: 12,
            left: 12,
            right: 12,
            child: Text(
              title,
              style: AppStyles.semibold(size: 14, AppColors.white),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
