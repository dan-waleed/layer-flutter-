
import "package:flutter/material.dart";
import "package:layout_project/class/songs.dart";
import "package:layout_project/widget/info_card.dart";

class home_page extends StatelessWidget {
  const home_page({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch:Colors.cyan),
      home:Scaffold(
        backgroundColor: Colors.blue,
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: Text('toufo songs'),
          leading: Container(child: Image.asset("assets/images/ppu.png",width: 40,height: 400,),padding: EdgeInsets.all(10.0),),
          actions: [
            Icon(Icons.add,size: 30,)
          ],
        ),
        body:Column(children: [Container(decoration:BoxDecoration(borderRadius:BorderRadius.circular(30),color:Colors.red
        ),
          child: SizedBox(height:50,
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround,crossAxisAlignment: CrossAxisAlignment.center,
             children: [Text("my music"),Text("shared"),Text('feed')
            ]
            ),
          )
        ),Expanded(
          child: ListView(
            children: [
              InfoCard(song:Songs(img_path: 'assets/images/ppu.png', name: "Dan waleed ", albom: 'the best song ', count_for_fev: 5)),
              InfoCard(song:Songs(img_path: 'assets/images/ppu.png', name: "Dan waleed ", albom: 'the best song ', count_for_fev: 5)),
              InfoCard(song:Songs(img_path: 'assets/images/ppu.png', name: "Dan waleed ", albom: 'the best song ', count_for_fev: 5)),
              InfoCard(song:Songs(img_path: 'assets/images/ppu.png', name: "Dan waleed ", albom: 'the best song ', count_for_fev: 5)),
              InfoCard(song:Songs(img_path: 'assets/images/ppu.png', name: "Dan waleed ", albom: 'the best song ', count_for_fev: 5)),
              InfoCard(song:Songs(img_path: 'assets/images/ppu.png', name: "Dan waleed ", albom: 'the best song ', count_for_fev: 5)),
              InfoCard(song:Songs(img_path: 'assets/images/ppu.png', name: "Dan waleed ", albom: 'the best song ', count_for_fev: 5)),
              
            ],
          ),
        )
        ]
        )
        )
         
        );

      

    
  }
}
