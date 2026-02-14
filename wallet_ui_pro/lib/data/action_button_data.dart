

import 'package:flutter/material.dart';

class  ActionButtonData {

    final String title;
    final IconData icon;

    ActionButtonData({
       required this.title,
       required this.icon,
    });
}

List<ActionButtonData> actionButtonData = [

  ActionButtonData(title: 'Deposit', icon: Icons.add),
  ActionButtonData(title: 'Withdraw', icon: Icons.credit_card),
  ActionButtonData(title: 'Invest', icon: Icons.trending_up),
  ActionButtonData(title: 'Top up', icon:Icons.arrow_circle_up_sharp),
  
];