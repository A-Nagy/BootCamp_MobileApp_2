import 'package:firstexamples/Core/Features/Home/homeScreen.dart';
import 'package:flutter/material.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return  Drawer(
     child: ListView(
       padding: EdgeInsets.zero,
       children: [
         const UserAccountsDrawerHeader(
             accountName: Text('Ahmad'),
             accountEmail: Text('Ahmad@nagy')),
         ListTile(
           leading: Icon(Icons.home),
           title: Text('Home'),
           onTap: (){
             Navigator.pushReplacement(context,
             MaterialPageRoute(builder: (_)=>const HomeScreen()));},
         ),
         ListTile(
           leading: Icon(Icons.person),
           title: Text('Profile'),
           onTap: (){
             Navigator.pushReplacement(context,
                 MaterialPageRoute(builder: (_)=>const HomeScreen()));},
         ),
         ListTile(
           leading: Icon(Icons.settings),
           title: Text('Setting'),
           onTap: (){
             Navigator.pushReplacement(context,
                 MaterialPageRoute(builder: (_)=>const HomeScreen()));},
         ),
         ListTile(
           leading: Icon(Icons.help),
           title: Text('Help'),
           onTap: (){
             Navigator.pushReplacement(context,
                 MaterialPageRoute(builder: (_)=>const HomeScreen()));},
         ),
         ListTile(
           leading: Icon(Icons.logout),
           title: Text('Logout'),
           onTap: (){
             Navigator.pushReplacement(context,
                 MaterialPageRoute(builder: (_)=>const HomeScreen()));},
         ),
       ],
     ),
    );
  }
}
