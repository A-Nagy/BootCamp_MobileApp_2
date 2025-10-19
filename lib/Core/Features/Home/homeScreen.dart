
import 'package:firstexamples/Core/Features/Home/home_drawer.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer:const HomeDrawer() ,
      appBar: AppBar(
        backgroundColor:const Color(0xff0867d5),
        title:const Text('Home',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                            letterSpacing: 2

        ),),
        centerTitle: true),
      body: Column(
        children: [
          SizedBox(
            height: 100,
            child: PageView(
              children: [
                bannerCard("assets/Images/o1.png","عرض خاص علي الدورات "),
                bannerCard("assets/Images/o2.png","عرض خاص علي الدورات "),
                bannerCard("assets/Images/o3.png","عرض خاص علي الدورات "),
              ],
            ),
          ),

          const SizedBox(height: 80),

          const Text('Welcome To Our Store',  textAlign: TextAlign.center,
              style:TextStyle(
                  color: Colors.black,
                  fontSize: 35,
                  fontWeight: FontWeight.bold
              )),

          const Spacer(),

      // 🔹 الإحصائيات أسفل الشاشة
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF133A67),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ) ,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            statCard("Total Courses",40,Icons.book),
            statCard("Total Certificate",20,Icons.menu_book),
            statCard("Total Customer",70,Icons.person),
          ],
        ),
      )
     ],
      ),
    );
  }
//ويديجت لبطاقة الاعلان
Widget bannerCard(String ImagePath, String title)
{
  return Container(
    margin:const EdgeInsets.symmetric(horizontal: 10 , vertical: 8),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      image: DecorationImage(
          image: AssetImage(ImagePath),
          fit:BoxFit.cover )
    ),
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.black.withOpacity(0.4),
      ),
      child: Center(
        child: Text(title,style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold
        )),
      ),
    ),
  );
}


Widget statCard(String title , int value , IconData icon){
    return Column(
      children: [
        Icon(icon,color: Colors.white,size: 36),
        const SizedBox(height: 8),
        Text("$value",
          style: TextStyle(
          fontSize: 22 , fontWeight: FontWeight.bold,color: Colors.white
          )),
        Text(title,style: const TextStyle(
            fontSize:15 , fontWeight: FontWeight.bold,color: Colors.white70))
      ],
    );
}
}
