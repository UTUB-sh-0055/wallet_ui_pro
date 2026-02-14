import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return 
      Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20 , vertical: 8),
           child: Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // image
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.2),
                      border: Border.all(
                      color: Colors.white.withValues(alpha: 0.5),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                         color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: Offset(0, 4)
                      )
                    ]
                  ),

                  child: ClipOval(
                       child: Image.asset(
                         "images/profile.jpg" ,
                          fit: BoxFit.cover,
                         errorBuilder: (context , error , stacktrace){
                              return Container(
                                  color: Colors.transparent,
                                child: Icon(
                                    Icons.person,
                                    color: Colors.white.withValues(alpha: 0.8),
                                    size: 24,
                                ),
                              );
                         }
                       ),

                  ),

                ),

                // iconMessage
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.2),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.5),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 10,
                            offset: Offset(0, 4)
                        )
                      ]
                  ),
                  child: IconButton(
                      onPressed: (){},
                      icon: Icon(Icons.message_sharp,
                        color: Colors.white.withValues(alpha: 0.9),
                        size: 24,
                      ),
                    padding: EdgeInsets.zero,
                     ),

                  
                )
              ],
           ),
      );
  }
}
