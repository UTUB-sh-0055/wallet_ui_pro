import 'package:flutter/material.dart';
import 'package:wallet_ui_pro/data/pocket_data.dart';

class PocketSection extends StatelessWidget {
  const PocketSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const  EdgeInsets.symmetric(horizontal: 15, vertical: 10),
     // base
      child: Column(
          children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     // title
                     Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Text(
                               "Pocket",
                               style: TextStyle(
                                 color: Colors.white,
                                 fontSize: 20,
                                 fontWeight: FontWeight.bold,
                               ),

                             ),
                             Text(
                               "Sist moving article.asm.24 USD",
                               style: TextStyle(
                                 color: Colors.white70,
                                 fontSize: 12,
                                ),
                             )
                           ],
                         ),

                     // btn
                     ElevatedButton(
                         onPressed: (){},
                          style: ElevatedButton.styleFrom(
                               backgroundColor: Colors.white,
                               padding: EdgeInsets.all(10),
                            shape: RoundedRectangleBorder(
                               borderRadius: BorderRadius.circular(12),
                            )
                          ),
                         child: Text(
                           "Create",
                           style: TextStyle(
                             color: Colors.black,
                             fontWeight: FontWeight.bold
                           ),
                         )
                     )
                   ],
              ),
            SizedBox(height: 5),
            // box
            Column(
              children: pocketData.map((item) {
                  return  Container(
                       padding: EdgeInsets.all(15),
                        margin: EdgeInsets.symmetric(vertical: 5),
                        decoration: BoxDecoration(
                         color: Colors.white,
                         borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.3),
                               blurRadius: 10,
                              offset: Offset(2, 2)
                            )
                          ]
                       ),

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                                Row(
                                    children: [
                                      Icon(
                                        item.isPositive ? Icons.arrow_circle_up :
                                        Icons.arrow_circle_down_rounded,
                                        color: item.isPositive ? Colors.green :
                                        Colors.red   ,
                                        size: 30,
                                      ),
                                      SizedBox(width: 5),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [

                                          Text(
                                            item.personName,
                                            style:TextStyle(
                                                color:Colors.black,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                            ) ,
                                          ),

                                          Text(
                                            "Total Investment",
                                            style:TextStyle(
                                              color:Colors.black54,
                                              fontSize: 14,
                                                                                        ) ,
                                          )

                                        ],
                                      ),
                                    ],
                                ),

                                   Row(
                                     children: [
                                       Column(
                                           children: [
                                             Text(
                                               item.totalAmount,
                                               style:TextStyle(
                                                 color:Colors.black,
                                                 fontSize: 18,
                                                 fontWeight: FontWeight.bold,
                                               ) ,
                                             ),

                                             Text(
                                               item.changeAmount,
                                               style:TextStyle(
                                                 color:item.isPositive ?Colors.green :
                                                     Colors.red,
                                                 fontSize: 14,
                                               ) ,
                                             )
                                           ],
                                       )
                                     ],
                                   )
                            ],
                      ),

                  );
               }).toList()
            ),
          ],
      ),
    );
  }
}
