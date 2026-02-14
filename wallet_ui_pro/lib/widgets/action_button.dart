import 'package:flutter/material.dart';
import 'package:wallet_ui_pro/data/action_button_data.dart';

class ActionButton extends StatelessWidget {
  const ActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const  EdgeInsets.symmetric(horizontal: 10 , vertical: 10),
         child: Row(
             mainAxisAlignment: MainAxisAlignment.spaceAround,
           children:  actionButtonData.map((item) {
                   return Column(
                        children: [
                            Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                       BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.3),
                                         offset: Offset(2, 2),
                                         blurRadius: 10
                                       )
                                  ]
                              ),

                                child: Column(
                                   crossAxisAlignment: CrossAxisAlignment.center,
                                   mainAxisAlignment: MainAxisAlignment.center,
                                   children: [
                                       Icon(
                                           item.icon,
                                          color: Colors.black,
                                          size: 28,

                                       ),
                                     const SizedBox(height: 2),
                                     Text(
                                       item.title,
                                       style: TextStyle(
                                         color: Colors.black,
                                         fontSize: 10,
                                         fontWeight: FontWeight.w600,
                                       ),
                                     )

                                   ],
                                ),
                            )
                        ],
                   );
           }).toList()  ,
         ),
    );
  }
}
