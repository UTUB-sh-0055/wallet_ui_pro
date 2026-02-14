import 'package:flutter/material.dart';

class WalletCard extends StatelessWidget {
  const WalletCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10 , vertical: 15),
        child:Container(
            padding: EdgeInsets.symmetric(horizontal: 15 , vertical: 30),
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors:[
                    Colors.white.withValues(alpha: 0.40),
                    Colors.white.withValues(alpha: 0.25),
                  ],
              ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
                color: Colors.white.withValues(alpha: 0.4),
                width: 1,
            ),
            boxShadow:[
              BoxShadow(
                 color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: Offset(0, 4),
              )
            ]
          ),

           child: Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
                  Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: const  Color(0xFF9A0555),
                          shape: BoxShape.circle,
                        ),
                        child:  Center(
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 1.2,
                              ),
                            ),
                            child:const Icon(
                              Icons.attach_money,
                              color: Colors.white,
                              size: 18,
                            ) ,
                          ),
                        ),

                      ),
                      const SizedBox(width: 10),
                      // text
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          const Text(
                            "Your Wallet",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                          const SizedBox(height: 3),

                          Text(
                            "Easy Access",
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.7),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          )

                        ],
                      ),
                    ],
                  ),
                 // icon

               const Text(
                 '\$23.55',
                 style: TextStyle(
                     color: Colors.white,
                     fontSize: 20,
                    fontWeight: FontWeight.bold
                 ),
               )

             ],

           ),

          // price


        ) ,
    );
  }
}
