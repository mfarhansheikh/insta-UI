import 'package:flutter/material.dart';
import 'package:insta/screen/inbox_screen.dart';

final  List<Map<String, String?>> stories = [
  {
    "name": "Your Story",
    "avatarUrl": "https://plus.unsplash.com/premium_photo-1668943072298-f6e7e774d680?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTN8fGluc3RhZ3JhbSUyMHByb2ZpbGV8ZW58MHx8MHx8fDA%3D",
  },
  {
    "name": "Adnan",
    "avatarUrl": "https://picsum.photos/id/1011/200/200",
  },
  {
    "name": "Anum Jadahun",
    "avatarUrl": "https://picsum.photos/id/1013/200/200",
  },
  {
    "name": "Mariyam Zakir",
    "avatarUrl": "https://picsum.photos/id/1014/200/200",
  },
  {
    "name": "Ariyan Ahmed Malik",
    "avatarUrl": "https://picsum.photos/id/1015/200/200",
  },
  {
    "name": "Ali_ki_hun_yaar",
    "avatarUrl": "https://picsum.photos/id/1016/200/200",
  },
];



class HomeScreen extends StatelessWidget {
  const HomeScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading:  IconButton(icon: const Icon(Icons.add, size: 30.0, color: Colors.black,),
        onPressed: (){},
        ),
        title: const Text("Instagram"),
        actions: [
          IconButton(icon:const Icon(Icons.favorite_border, size: 40.0, color: Colors.red,),
          onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (_) => InboxScreen()),);
          },
          )
        ],
      ) ,


      body: ListView(
        children: [
          SizedBox(
            height: 110,
            child: ListView.builder(scrollDirection: Axis.horizontal,
            itemCount: stories.length,
            itemBuilder: (_, index){
              final s = stories[index];
              return Padding(padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  CircleAvatar(radius: 30, backgroundImage: 
                  NetworkImage(stories[index]['avatarUrl']!),
                   ),
                  const SizedBox(height:  5),
                   Text(stories[index]['name']!),

                  
                ],
              ),
              
              
              
              );
            },
            
            ),
          ),
          const Divider(),
          ListTile(
            leading: const CircleAvatar( backgroundImage: NetworkImage("https://picsum.photos/id/1014/200/200"),),
            title:  const Text("Mariyam Zakir"),
            trailing: const Icon(Icons.more_vert),
          ),


          Container(
            height: 250,
            color: Colors.grey[300],
          ),

        ],
      ),
    );
  }
}






