import 'package:flutter/material.dart';

class InfoCards extends StatelessWidget {
  const InfoCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const  EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
             // box 1
             Container(
               width: 150,
               height: 150,
               padding: EdgeInsets.all(10),
               decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                 boxShadow: [
                   BoxShadow(
                     color: Colors.black.withValues(alpha: 0.5),
                     blurRadius: 10,
                     offset: Offset(2, 2)
                   )
                 ]
               ),
               child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                               Container(
                                 width: 50,
                                 height: 50,
                                 decoration: BoxDecoration(
                                   color: const  Color(0xFF9A0555),
                                   shape: BoxShape.circle,
                                 ),
                                 child: Icon(
                                     Icons.account_balance_wallet_rounded,
                                    color: Colors.white,
                                 ),
                               ),
                                SizedBox(width: 2),
                             Text(
                                 "Cashless",
                                  style: TextStyle(
                                    color:Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16
                                  ),
                             )
                           ],
                        ),

                        Container(
                           width: 140,
                           height: 60,
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Text(
                                  "25% - 55%",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                      fontWeight: FontWeight.w500
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  "Tax-free saving",
                                  style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400
                                  ),
                                ),

                              ],
                          ),

                        )
                    ],


               ),

             ),

             // box 2
             Container(
               width: 150,
               height: 150,
               padding: EdgeInsets.all(15),
               decoration: BoxDecoration(
                   color: Colors.white,
                   borderRadius: BorderRadius.circular(10),
                   boxShadow: [
                     BoxShadow(
                         color: Colors.black.withValues(alpha: 0.5),
                         blurRadius: 10,
                         offset: Offset(2, 2)
                     )
                   ]
               ),
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.spaceAround,
                 children: [
                   Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       Container(
                         width: 50,
                         height: 50,
                         decoration: BoxDecoration(
                           color: const  Color(0xFF9A0555),
                           shape: BoxShape.circle,
                         ),
                         child: Icon(
                           Icons.percent_rounded,
                           color: Colors.white,
                         ),
                       ),

                       SizedBox(width: 2),

                       Text(
                         "Interest",
                         style: TextStyle(
                             color:Colors.black,
                             fontWeight: FontWeight.bold,
                             fontSize: 16
                         ),
                       )
                     ],
                   ),

                   Container(
                     width: 140,
                     height: 60,
                     padding: const EdgeInsets.all(5),
                     decoration: BoxDecoration(
                       color: Colors.black,
                       borderRadius: BorderRadius.circular(10),
                     ),
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [

                         Text(
                           "30% - 75%",
                           style: TextStyle(
                               color: Colors.white,
                               fontSize: 16,
                               fontWeight: FontWeight.w500
                           ),
                         ),
                         SizedBox(height: 2),
                         Text(
                           "Annual rate",
                           style: TextStyle(
                               color: Colors.white70,
                               fontSize: 12,
                               fontWeight: FontWeight.w400
                           ),
                         ),

                       ],
                     ),

                   )
                 ],


               ),

             ),

           ],
      ),
    );
  }
}
