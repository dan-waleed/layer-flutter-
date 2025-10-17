import 'package:flutter/material.dart';
import 'package:layout_project/class/songs.dart';

// ignore: must_be_immutable
class InfoCard extends StatelessWidget {
  Songs song;
    InfoCard({super.key,
  required this.song});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
        ),
        padding: const EdgeInsets.all(8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left section (image + text)
            SizedBox(width: 200,
              child: Row(mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(song.img_path,
                    width: 80,
                    height: 50,alignment: AlignmentGeometry.center,
              
                  ),
                  SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(song.name, style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(song.albom),
                    ],
                  ),
                ],
              ),
            ),

            

            // Right section (favorite + count)
            Container(
              padding:EdgeInsets.fromLTRB(0, 0, 20, 0),
              child: SizedBox(width: 100,
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [Container(child: const Icon(Icons.play_arrow, color: Colors.black54,size:44,),alignment: Alignment.centerRight,),
                    Column(
                      children: [
                        const Icon(Icons.local_fire_department, color: Colors.red,size: 30,),
                        Text(song.count_for_fev.toString())
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
