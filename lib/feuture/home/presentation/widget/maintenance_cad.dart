import 'package:flutter/material.dart';
import 'package:t_cars/core/models/maintenance_model.dart';
import 'package:t_cars/core/theme/colors.dart';
import 'package:t_cars/core/theme/text_styles.dart';
import 'package:t_cars/core/utils/constants/spacing.dart';
import 'package:url_launcher/url_launcher_string.dart';

class MaintenanceCard extends StatelessWidget {
  final MaintenanceCenter center;
  final double distance;

  const MaintenanceCard({
    required this.center,
    required this.distance,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: ColorsManager.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            center.imageUrl,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              width: 60,
              height: 60,
              color: ColorsManager.grayNormalHover.withValues(alpha: 0.2),
              child: Icon(Icons.car_repair, color: ColorsManager.primaryBlue),
            ),
          ),
        ),
        title: Text(
          center.name,
          style: TextStylesManager.bold14.copyWith(
            color: ColorsManager.textColor,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: List.generate(
                5,
                (i) => Icon(
                  i < center.rating.round()
                      ? Icons.star_rounded
                      : Icons.star_border_rounded,
                  color: ColorsManager.yellow,
                  size: 15,
                ),
              ),
            ),
            verticalSpace2,
            Text(
              "${distance.toStringAsFixed(1)} km away",
              style: TextStylesManager.regular12.copyWith(
                color: ColorsManager.textSecondaryColor,
              ),
            ),
          ],
        ),
        trailing: GestureDetector(
          onTap: () {
            final url =
                'https://www.google.com/maps/search/?api=1&query=${center.lat},${center.lng}';
            launchUrlString(url);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: ColorsManager.primaryBlue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.location_on,
                  size: 15,
                  color: ColorsManager.primaryBlue,
                ),
                horizontalSpace4,
                Text(
                  'Map',
                  style: TextStylesManager.medium12.copyWith(
                    color: ColorsManager.primaryBlue,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
