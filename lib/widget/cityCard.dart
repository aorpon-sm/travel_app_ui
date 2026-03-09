
import 'package:flutter/material.dart';
class Citycard extends StatelessWidget {
  final String img,city;

  const Citycard({super.key, required this.img, required this.city});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.network(img,
              // height: 200,
              // width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            height: 200,
            color: Colors.black.withOpacity(0.25),
          ),
          Positioned(
            bottom:10,
            left:8,

            child: Text(city,style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),),
          )



        ],
      ),
    );;
  }
}
