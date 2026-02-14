import 'package:flutter/material.dart';
import '../widgets/action_button.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/info_cards.dart';
import '../widgets/pocket_section.dart';
import '../widgets/profile_header.dart';
import '../widgets/wallet_card.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
       decoration: const BoxDecoration(
           gradient: LinearGradient(
               colors: [
                 Color(0xFF9A0555),
                 Color(0xFFD2559D),
                 Color(0xFFEEDFF3),
               ],
             begin: Alignment.topCenter,
             end: Alignment.bottomCenter,
             stops: [0.0 , 0.7, 1.0]
           ),
       ),
         child:Scaffold(
             backgroundColor: Colors.transparent,
           body: SafeArea(
               child: SingleChildScrollView(
                   padding: const EdgeInsets.all(15),
                 child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ProfileHeader()
                          ProfileHeader(),

                         // WalletCard(),
                         WalletCard(),

                         // ActionButtons(),
                        ActionButton(),

                        // InfoCards(),
                        InfoCards(),
                       // PocketSection(),
                        PocketSection(),


                      ],
                 ),
               )
           ),
            bottomNavigationBar: const BottomNav(),

         ) ,

    );
  }
}
