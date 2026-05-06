import 'package:flutter/material.dart';

void main(){
  runApp(const MoodSelectorApp());
}

class MoodSelectorApp extends StatelessWidget{
  const MoodSelectorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(debugShowCheckedModeBanner: false,home: MoodPage(),);
  }
}

class MoodPage extends  StatefulWidget{
  const MoodPage({super.key});

  @override
  State<StatefulWidget> createState()=>_ModePageState();

}

class _ModePageState extends State<MoodPage>{
  String moodEmoji='😊';
  String moodText='laugh';

  void changeMode(){
    setState(() {
      moodEmoji='😂';
      moodText='cry';
    });
  }
  @override
  Widget build(BuildContext context) {
   return  Scaffold(appBar: AppBar(title: const Text('hello'),centerTitle: true,),
   body: Center(
     child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
       children: [
         Text(moodEmoji,style: const TextStyle(fontSize: 100),),
         Text(moodText,style: const TextStyle(fontSize: 30),),
       const SizedBox(height: 40,),
         ElevatedButton(onPressed: changeMode, child: const Text('click'),),
       ],
     ),

   ),
   );
  }

}