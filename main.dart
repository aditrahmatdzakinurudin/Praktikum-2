import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Screen1(),
    );
  }
}

// ================= SCREEN 1 =================

class Screen1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,

      body: Column(
        children: [

          // BAGIAN ATAS BIRU
          Container(
            height: 250,
            width: double.infinity,

            decoration: BoxDecoration(
              color: Colors.blue.shade100,

              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(80),
                bottomRight: Radius.circular(80),
              ),
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Text(
                  "Profile",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 20),

                CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage("assets/foto.jpg"),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),

          // NAMA
          Container(
            padding: EdgeInsets.all(15),

            child: Row(
              children: [

                Icon(Icons.person),

                SizedBox(width: 20),

                Text(
                  "Aditya Rahmat Dzaki Nurudin",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),

          // NBI
          Container(
            padding: EdgeInsets.all(15),

            child: Row(
              children: [

                Icon(Icons.numbers),

                SizedBox(width: 20),

                Text(
                  "1462300113",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),

          // EMAIL
          Container(
            padding: EdgeInsets.all(15),

            child: Row(
              children: [

                Icon(Icons.email),

                SizedBox(width: 20),

                Text(
                  "aditya@gmail.com",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),

          // BUTTON MASUK SCREEN 2
          ElevatedButton(
            onPressed: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Screen2(),
                ),
              );

            },

            child: Text("Masuk"),
          ),

        ],
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        items: [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: "Movie",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

// ================= SCREEN 2 =================

class Screen2 extends StatelessWidget {

  List gambar = [

    "https://picsum.photos/200?1",
    "https://picsum.photos/200?2",
    "https://picsum.photos/200?3",
    "https://picsum.photos/200?4",
    "https://picsum.photos/200?5",
    "https://picsum.photos/200?6",
    "https://picsum.photos/200?7",
    "https://picsum.photos/200?8",
    "https://picsum.photos/200?9",
    "https://picsum.photos/200?10",

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Aditya Rahmat D.N"),
        backgroundColor: Colors.blue,
      ),

      body: GridView.builder(

        padding: EdgeInsets.all(10),

        itemCount: gambar.length,

        gridDelegate:
        SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),

        itemBuilder: (context, index) {

          return Image.network(
            gambar[index],
            fit: BoxFit.cover,
          );
        },
      ),
    );
  }
}