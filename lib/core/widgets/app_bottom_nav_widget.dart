import 'package:material_ui/material_ui.dart';
import 'package:zar3a/core/theme/app_colors.dart';
import 'package:zar3a/core/theme/app_text_styles.dart';


/// عنصر واحد في شريط التنقل السفلي.
class AppBottomNavItem {
  const AppBottomNavItem(this.icon, this.label);

  final IconData icon;
  final String label;
}

/// شريط التنقل السفلي الثابت للتطبيق كله على شكل كبسولة (Pill).
/// استخدمه في أي شاشة: AppBottomNavWidget(currentIndex: ..., onTap: ...)
class AppBottomNavWidget extends StatelessWidget {
  const AppBottomNavWidget({
    super.key,
    this.currentIndex = 0,
    required this.onTap,
    this.items = defaultItems,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<AppBottomNavItem> items;

  /// العناصر الافتراضية: 0 = الرئيسية, 1 = نباتاتي, 2 = المتجر, 3 = دليل المستخدم
  static const defaultItems = [
    AppBottomNavItem(Icons.home, 'الرئيسية'),
    AppBottomNavItem(Icons.eco_outlined, 'نباتاتي'),
    AppBottomNavItem(Icons.storefront_outlined, 'المتجر'),
    AppBottomNavItem(Icons.menu_book_outlined, 'دليل المستخدم'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        // كبسولة كاملة: نص دايرة من اليمين والشمال
        borderRadius: BorderRadius.circular(100),
        // شادو خفيف يباين البار عن اللي تحته
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () => onTap(i),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
                  decoration: BoxDecoration(
                    color: i == currentIndex ? AppColors.secondary : Colors.transparent,
                    // العنصر المحدد كمان كبسولة
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(items[i].icon,
                          color: i == currentIndex ? Colors.white : AppColors.text.withOpacity(0.5)),
                      // FittedBox بيصغر الخط شوية لو الاسم طويل بدل ما يتقطع
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          items[i].label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.captionBold.copyWith(
                              color: i == currentIndex ? Colors.white : AppColors.text.withOpacity(0.5)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
