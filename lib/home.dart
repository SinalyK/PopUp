import 'package:flutter/material.dart';
import 'package:pop_up/firstPage.dart';
import 'package:pop_up/second_page.dart';
import 'package:pop_up/third_page.dart';

import 'model/tabs.dart';

class HomePage extends StatefulWidget{
  const HomePage({super.key});

  @override
  State<HomePage> createState() {
    return _HomePageState();
  }
}


class _HomePageState extends State<HomePage>{

  IconData _iconData=Icons.person;
  int _count=0;

  void _showSnackbar(){
    SnackBar snackBar= SnackBar(
        content:  const Text("Nous avons montre une Snackbar"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      elevation: 5,
      margin: const EdgeInsets.all(8),
      behavior: SnackBarBehavior.floating,
      showCloseIcon: true,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void _simpleDialog(){
    showDialog(context: context,
        builder: (BuildContext context){
      return SimpleDialog(
        title: const Text("Change l'icone"),
        children: [
          _dialogButton(text: "Home", iconData: Icons.house),
          _dialogButton(text: "Personne", iconData: Icons.person)
        ],
      );
        });
  }

  TextButton _dialogButton({required String text,required IconData iconData}){
    return TextButton(
        onPressed: (){
          setState(() {
            _iconData=iconData;
            Navigator.pop(context);
          });
        },
        child: Row(
          children: [
            Icon(iconData),
             Text(text)
          ],
        )
    );
  }

  void _alertDialog(){
    showDialog(
        context: context,
        builder: (BuildContext context){
          return AlertDialog(
            title: const Text("Incrementation"),
            content: const Text("Etes vous sur de vouloir incrementer ?"),
            actions: [
              TextButton(onPressed: (){
                Navigator.pop(context);
              }, child: const Text("Annuler")),
              TextButton(onPressed: (){
                setState(() {
                  _count++;
                });
                Navigator.pop(context);
              }, child: const Text("OK"))
            ],
          );
        });
  }
  Widget widget1= const ThirdPage(text: "Troisieme Page");
  final List<Tabs> _tabs=[
    Tabs(widget: FirstPage(), iconData: Icons.nature_people, name: "Premiere Page"),
    Tabs(widget: SecondPage(), iconData: Icons.navigation, name: "Seconde Page"),
  ];

  @override
  Widget build(BuildContext context) {

    return DefaultTabController(
        length: _tabs.length,
        child: Scaffold(
          appBar: AppBar(
            title: const Text("Pop Up et Nav"),
            centerTitle: true,
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            bottom: TabBar(
                tabs: _tabs.map((t)=>t.tab).toList())
            ),
            drawer:  Drawer(
              child: Column(
                children: [
                  const DrawerHeader(child: Text("Apprendre le Drawer")),
                  Column(
                    children: _tabs.map((t){
                      return TextButton(onPressed: (){
                        setState(() {

                        });
                      }, child: Text(t.name));
                    }).toList(),
                  )
                ],
              ),
            ),
            bottomNavigationBar: BottomNavigationBar(
                items: _tabs.map((t)=>t.item).toList()
            ),
            body: TabBarView(
                children: _tabs.map((t)=>t.widget).toList())
          ),
    );
  }
}