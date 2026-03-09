import 'package:assignment_1/widget/bookHotel.dart';
import 'package:assignment_1/widget/cityCard.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {

    List<Map<String,String>> CityGrid=[
      {
        'img':'https://ik.imgkit.net/3vlqs5axxjf/external/ik-seo/http://images.ntmllc.com/v4/destination/France/Paris/112102_SCN1_Paris_iStock000019121531_Z3E3B4/Paris-Scenery.jpg?tr=w-656%2Ch-390%2Cfo-auto',
        'city':'Paris'
      },
      {
        'img':'https://afar.brightspotcdn.com/dims4/default/3da8482/2147483647/strip/true/crop/3000x1500+0+369/resize/1440x720!/quality/90/?url=https%3A%2F%2Fk3-prod-afar-media.s3.us-west-2.amazonaws.com%2Fbrightspot%2Fb2%2Ff4%2F9a1ebe3f427f8e5eb937f8df8998%2Ftravelguides-maldives-videomediastudioeurope-shutterstock.jpg',
        'city':'Maldives'
      },
      {
        'img':'https://media.istockphoto.com/id/183342824/photo/stylized-aerial-view-of-dubai-city.jpg?s=612x612&w=0&k=20&c=outZOT9DOF6lRhp9S6pXY-FHVt1_9yW3e4ToE2-S1N0=',
        'city':'Dubai'
      },
      {
        'img':'https://etimg.etb2bimg.com/photo/115997634.cms',
        'city':'Bali'
      },
    ];

    final List<Map<String, String>> hotel=[
      {
        'title': 'Romantic Paris Gateway',
        'price': '\$799',
        'img': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ43aRLEoqLl2G8Kni012UPX2ucyPS7sebRYg&s',
      },
      {
        'title': 'Bali Adventure Tour',
        'price': '\$599',
        'img': 'https://www.water-sports-bali.com/wp-content/uploads/2019/11/Ayung-River-Ubud.jpg',
      },
      {
        'title': 'Nepal Tour',
        'price': '\$300',
        'img': 'https://assets.cntraveller.in/photos/6621101e437714505a7ebe56/16:9/w_1280,c_limit/GettyImages-1439040510.jpg',
      },
      {
        'title': 'Maldives Tour',
        'price': '\$500',
        'img': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcReR9Uns1_rIDNosFY9z7YaB9lGyzOpfd8MXQ&s',
      },
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Image.network(
                    'https://vj-prod-website-cms.s3.ap-southeast-1.amazonaws.com/agdfshasj-1752286388901.jpg',
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    height: 250,
                    color: Colors.black.withOpacity(0.20),
                  ),
                  Positioned(
                    left: 12,
                    top: 70,
                    child: Text('Explore the World',style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                    ),),
                  ),
          
                 Positioned(
                   bottom: 70,
                   left: 10,
                   right: 70,
                   child: TextFormField(
                     decoration: InputDecoration(
                       filled: true,
                       border: OutlineInputBorder(
                         borderRadius: BorderRadius.circular(10)
                       ),
                       hintText: 'Search destination...',
                       hintStyle: TextStyle(fontSize: 20),
                       prefixIcon: Icon(Icons.search)
                     ),
                   ),
                 )
          
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text('Top Destinations',style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold
                ),),
              ),
               Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: GridView.builder(
                    shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.4,
          
                      ),
                      itemCount: CityGrid.length,
                      itemBuilder: (context,index){
                        final city=CityGrid[index];
                        return Citycard(img: city['img']!, city: city['city']!);
                      }
                  ),
                ),
          
              SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Text('Trending Packages',
                  style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ),
              BookHotel(hotels: hotel),




            ],
          ),
        ),
      ),
    );
  }
}


