import 'package:flutter/material.dart';


class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {

  int selectedIndex = 0 ;
  final List<IconData> icons = [
    Icons.bookmark_border,
    Icons.bar_chart_rounded,
    Icons.chat_bubble_outline_rounded,
    Icons.person_outline_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 70 , right: 70 , bottom: 10),
          padding: EdgeInsets.symmetric(horizontal: 15 , vertical: 5),
          decoration: BoxDecoration(
              color: Color(0xFF9A0555),
              borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                  color:  Colors.black.withValues(alpha: 0.15),
                blurRadius: 10,
                offset: const Offset(0, 4)
              )
            ]
           ),

        child: Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(icons.length, (index) {
            final isSelected = selectedIndex == index;
                return GestureDetector(
                    onTap: (){
                          setState(() {
                              selectedIndex = index;
                          });
                    },
                  child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                       curve: Curves.easeInOut,
                    padding:  const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                          color: isSelected ? Colors.white : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: Icon(
                         icons[index],
                         size: 26,
                      color:  isSelected?const Color(0xFF9A0555): Colors.white,
                    ),

                  ),
                );
          }),
        ),

    );
  }
}
