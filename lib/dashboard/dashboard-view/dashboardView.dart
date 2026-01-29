import 'package:figmaui/utils/app_font.dart';
import 'package:flutter/material.dart';


import '../model/ProductCell.dart';
class ProductItem {
  final String imageUrl;
  final String price;
  final String location;
  final String unit; // e.g., "Hr" or "Kg"

  ProductItem({
    required this.imageUrl,
    required this.price,
    required this.location,
    required this.unit,
  });
}

class dashboardView extends StatefulWidget {
  const dashboardView({super.key});
  @override
  State<dashboardView> createState() => _dashboardViewState();
}

class _dashboardViewState extends State<dashboardView> {
  final List<ProductItem> items = [
    ProductItem(
      imageUrl: 'https://m.media-amazon.com/images/I/71n+oX8ELuL._SY879_.jpg',
      price: '25000',
      location: 'KR Halli',
      unit: 'kg',
    ),
    ProductItem(
      imageUrl: 'https://thumbs.dreamstime.com/z/farmer-india-traditional-attire-58418191.jpg?ct=jpeg',
      price: '400',
      location: 'Adivala',
      unit: 'Kg',
    ),
    ProductItem(
      imageUrl: 'https://cdn.britannica.com/16/234216-050-C66F8665/beagle-hound-dog.jpg',
      price: '1200',
      location: 'Nandihalli',
      unit: 'Hr',
    ),
    ProductItem(
      imageUrl: 'https://m.media-amazon.com/images/I/51KuQyc-BIL._SY300_SX300_QL70_FMwebp_.jpg',
      price: '1250',
      location: 'Ranganathpura',
      unit: 'Hr',
    ),
    ProductItem(
      imageUrl: 'https://m.media-amazon.com/images/I/71n+oX8ELuL._SY879_.jpg',
      price: '4100',
      location: 'Adivala-pop',
      unit: 'Kg',
    ),
    ProductItem(
      imageUrl: 'https://cdn.britannica.com/16/234216-050-C66F8665/beagle-hound-dog.jpg',
      price: '1800',
      location: 'Nandihalli-igh',
      unit: 'Hr',
    ),
    ProductItem(
      imageUrl: 'https://thumbs.dreamstime.com/z/farmer-india-traditional-attire-58418191.jpg?ct=jpeg',
      price: '1950',
      location: 'Ranganathpura-Mathura',
      unit: 'Hr',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      backgroundColor: Colors.green,
      title: Text('New Adds'),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_back), // Or Icons.close, Icons.exit_to_app
            onPressed: () {
              // This takes the user back to the previous screen
             /// Navigator.of(context).pop();
              Navigator.pushNamed(context, '/listview');
            },
          ),
        ],


),
      drawer: Drawer(
        shadowColor: Colors.white,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.blue,
        child: ListView(
          padding: EdgeInsets.all(8),
          children: [
            const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.red,
                  image:DecorationImage(
                    image: NetworkImage('https://cdn.jim-nielsen.com/ios/1024/unify-cloud-file-manager-2015-07-21.png?rf=1024'),
                    fit: BoxFit.cover, // This makes the image fill the box
                  ),
            )
            ,child: Text('data'))
            ,

            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Http-Get'),
              onTap: () {
                // Handle navigation or logic here
                print("Button Pressed!");
                Navigator.pushNamed(context, '/productlistscreen');
                // Closes the drawer
              },
            ),
            // ADD NEW ITEM HERE
            ListTile(
              leading: const Icon(Icons.back_hand_outlined),
              title: const Text('Http-Post'),
              onTap: () {
                Navigator.pushNamed(context, '/productpostsdata');
              },
            ),

            ListTile(
              leading: const Icon(Icons.add),
              title: const Text('Dio-Post'),
              onTap: () {

                Navigator.pushNamed(context, '/diopostexample');
              },
            ),

            ListTile(
              leading: const Icon(Icons.dialpad_outlined),
              title: const Text('Dio-Get'),
              onTap: () {
                Navigator.pushNamed(context, '/diogetexample');
              },
            ),

            ListTile(
              leading: const Icon(Icons.camera),
              title: const Text('Camera'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.map),
              title: const Text('Google map'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

          ],
        ),
      ),

      backgroundColor: Colors.white ,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount
              (
              crossAxisCount: 2,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              childAspectRatio: 0.75,
            ),
                itemCount: items.length,
                itemBuilder: (context,index) {
                  var products = ProductCell(item: items[index]);
                  return Container(
                    color: Colors.lightGreen,
                    width: 90,
                    height: 90,
                    margin: EdgeInsets.all(2),
                    child: Column(
                      children: [
                        SizedBox(height: 6.0),
                        Expanded(
                          child: Image.network(products.item.imageUrl ,fit: BoxFit.contain),
                        ),
                        SizedBox(height: 6.0),
                        Text('${products.item.price} /${products.item.unit}' ,style: TextStyle(
                          fontFamily:'Montserrat' ,fontSize: 14 ,fontWeight: FontWeight.bold ,
                        ) ),
                        SizedBox(height: 0.0),
                        Text('@${products.item.location}'),
                      ],
                    ),
                  );
                },
            )
            ),

            Padding(padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),

                  onPressed: (){
                    print("Button Pressed!");
                    Navigator.pushNamed(context, '/profileview');
                    },

                  child: const Text(
                    'Skip..',
                    style: TextStyle(
                      fontFamily:'Montserrat' ,
                      fontSize: 14 ,
                      fontWeight: FontWeight.bold ,
                    ),
                  )
              ),
            ),)
          ],
        ),
      ),

    );
  }
}
