import 'package:flutter/material.dart';
import 'package:pop_up/second_page.dart';
import 'package:pop_up/third_page.dart';

class FirstPage extends StatelessWidget{
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("First Page"),
      ),
      body: Column(
        children: [
          TextButton(onPressed: (){
            MaterialPageRoute route= MaterialPageRoute(builder: (BuildContext context){
              return const SecondPage();
            });
            Navigator.of(context).push(route);
          }, child: const Text("Aller a la page suivante")),
          TextField(
            decoration: const InputDecoration(
              hintText:"Entrez le texte a passer",
              border: OutlineInputBorder()
            ),
            onSubmitted: (stringToPass){
              Navigator.push(context,MaterialPageRoute(builder: (ctx){
                return ThirdPage(text: stringToPass);
              }));
            },
          )
        ],
      )
    );
  }

}