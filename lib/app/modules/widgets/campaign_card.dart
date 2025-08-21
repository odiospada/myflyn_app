import 'package:flutter/material.dart';
import 'package:myflyn_app/app/data/menu_item_model.dart';
import 'package:myflyn_app/app/modules/widgets/app_text.dart';

class CampaignCard extends StatelessWidget {
  final MenuItemModel item;

  const CampaignCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      elevation: 0,
      margin: const EdgeInsets.all(8),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                item.iconPath,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Container(
              height: 100,
              width: 240,
              constraints: const BoxConstraints(
                minWidth: 225,
                maxWidth: double.infinity,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        item.title,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      const SizedBox(height: 4),
                      AppText(
                        item.subTitle,
                        fontSize: 13,
                        maxLines: 1,
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8F3FE),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const AppText(
                          "F&B",
                          fontSize: 10,
                          color: Color(0xFF8130EF),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8F3FE),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const AppText(
                          "패션",
                          fontSize: 10,
                          color: Color(0xFF8130EF),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8F3FE),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const AppText(
                          "육아/키즈",
                          fontSize: 10,
                          color: Color(0xFF8130EF),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8F3FE),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const AppText(
                          "리빙/인테리어",
                          fontSize: 10,
                          color: Color(0xFF8130EF),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
