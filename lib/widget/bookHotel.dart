import 'package:flutter/material.dart';
class BookHotel extends StatelessWidget {

  final List<Map<String, String>> hotels;


  const BookHotel({
    super.key, required this.hotels,
  });



  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: hotels.length,
          itemBuilder: (context,index){
            final hotel = hotels[index];
            return Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: SizedBox(
                height: 120,
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 5,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(
                      hotel['img']!,
                        height: 120,
                        width: 120,
                        fit: BoxFit.cover,
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(hotel['title']!,style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),),
                              Text('🕕 4 nights · 5 days'),
                              SizedBox(height: 4,),
                              Row(
                                children: [
                                  Text(hotel['price']!,style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,

                                  ),),
                                  Spacer(),
                                  ElevatedButton(onPressed: (){}, child: Text('Book Now'),
                                    style: ElevatedButton.styleFrom(
                                        minimumSize: Size(0, 28), // smaller button height
                                        padding:
                                        EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        backgroundColor: Colors.blue,
                                        foregroundColor: Colors.white
                                    ),
                                  )

                                ],
                              )


                            ],
                          ),
                        ),
                      )
                    ],
                  ),

                ),
              ),
            );
          }
      ),
    );
  }
}