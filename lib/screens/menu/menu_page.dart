import 'package:material_ui/material_ui.dart';

import '../../app/configs/colors.dart';
import '../../app/configs/text.dart';
import '../../widgets/menu_item.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({
    super.key,
    required this.onMenuItemTapped,
    required this.animation,
    this.currentRoute,
  });

  final ValueChanged<int> onMenuItemTapped;
  final Animation<double> animation;
  final String? currentRoute;

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int? _hoveredIndex;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final rowHeight = ((size.height - 160) / ksMenu.length).clamp(54.0, 94.0);
    return SlideTransition(
      position: widget.animation.drive(
        Tween(
          begin: const Offset(0, -1),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOutQuad)),
      ),
      child: ColoredBox(
        color: AppColors.kPrimary,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              size.width < 768 ? 20 : size.width * 0.1,
              112,
              20,
              28,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var index = 0; index < ksMenu.length; index++)
                  MouseRegion(
                    onEnter: (_) => setState(() => _hoveredIndex = index),
                    onExit: (_) => setState(() => _hoveredIndex = null),
                    child: MenuItem(
                      label: ksMenu[index].label,
                      index: index,
                      height: rowHeight,
                      isHovered: _hoveredIndex == index,
                      isSelected: widget.currentRoute == ksMenu[index].route,
                      onTap: () => widget.onMenuItemTapped(index),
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
