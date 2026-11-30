import 'package:flutter/material.dart';

void main(){
  runApp(const StudentProfile());
}


class StudentProfile extends StatelessWidget{
  const StudentProfile({super.key});
  
  @override
  Widget build(BuildContext context){
    return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme:ThemeData(
    ),
    home:Scaffold(
    backgroundColor: Colors.white,
      appBar:AppBar(
       title:const Center(child:
         Text("Student Profile")), 
        backgroundColor:Colors.yellow
        )
        ,
      body: const Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Text('Kritsada Beapthong',style:(TextStyle(
            fontWeight: FontWeight.bold,
          fontSize:24

        ))),
          Text('673040614-4',style:(
          TextStyle(
            fontStyle:FontStyle.italic,
            fontSize:24
          )))
          ],
        )
      ),
      ),
    );
  }
}

